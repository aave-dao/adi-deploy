// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.0;

import '../BaseDeployerScript.sol';
import {
  TransparentProxyFactory
} from 'solidity-utils/contracts/transparent-proxy/TransparentProxyFactory.sol';
import 'adi-scripts/CCC/DeployCrossChainController.sol';

abstract contract BaseCCCNetworkDeployment is BaseDeployerScript, BaseCCCDeploy {
  function _execute(Addresses memory addresses) internal override {
    addresses.crossChainControllerImpl = _deployCCCImpl();
    address crossChainController;
    // if address is 0 means that ccc will not be emergency consumer
    if (CL_EMERGENCY_ORACLE() == address(0)) {
      crossChainController = TransparentProxyFactory(addresses.proxyFactory).createDeterministic(
        addresses.crossChainControllerImpl,
        addresses.executor, // owner of the proxy admin
        abi.encodeWithSelector(
          CrossChainController.initialize.selector,
          addresses.owner,
          addresses.guardian,
          new ICrossChainController.ConfirmationInput[](0),
          new ICrossChainController.ReceiverBridgeAdapterConfigInput[](0),
          new ICrossChainController.ForwarderBridgeAdapterConfigInput[](0),
          new address[](0),
          new ICrossChainController.OptimalBandwidthByChain[](0)
        ),
        keccak256(abi.encode(SALT()))
      );
    } else {
      crossChainController = TransparentProxyFactory(addresses.proxyFactory).createDeterministic(
        addresses.crossChainControllerImpl,
        addresses.executor,
        abi.encodeWithSelector(
          ICrossChainControllerWithEmergencyMode.initialize.selector,
          addresses.owner,
          addresses.guardian,
          CL_EMERGENCY_ORACLE(),
          new ICrossChainController.ConfirmationInput[](0),
          new ICrossChainController.ReceiverBridgeAdapterConfigInput[](0),
          new ICrossChainController.ForwarderBridgeAdapterConfigInput[](0),
          new address[](0),
          new ICrossChainController.OptimalBandwidthByChain[](0)
        ),
        keccak256(abi.encode(SALT()))
      );

      addresses.clEmergencyOracle = CL_EMERGENCY_ORACLE();
    }

    addresses.proxyAdminCCC = TransparentProxyFactory(addresses.proxyFactory).getProxyAdmin(
      crossChainController
    );
    addresses.crossChainController = crossChainController;
  }
}

contract Ethereum is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.ETHEREUM;
  }
}

contract Polygon is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0xDAFA1989A504c48Ee20a582f2891eeB25E2fA23F;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.POLYGON;
  }
}

contract Avalanche is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0x41185495Bc8297a65DC46f94001DC7233775EbEe;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.AVALANCHE;
  }
}

contract Arbitrum is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.ARBITRUM;
  }
}

contract Optimism is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.OPTIMISM;
  }
}

contract Metis is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.METIS;
  }
}

contract Binance is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0xcabb46FfB38c93348Df16558DF156e9f68F9F7F1;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.BNB;
  }
}

contract Base is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.BASE;
  }
}

contract Gnosis is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0xF937ffAeA1363e4Fa260760bDFA2aA8Fc911F84D;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.GNOSIS;
  }
}

contract Scroll is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.SCROLL;
  }
}

contract Celo is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0x91b21900E91CD302EBeD05E45D8f270ddAED944d;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.CELO;
  }
}

contract Zksync is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.ZKSYNC;
  }
}

contract Linea is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.LINEA;
  }
}

contract Sonic is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0xECB564e91f620fBFb59d0C4A41d7f10aDb0D1934;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.SONIC;
  }
}

contract Ink is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.INK;
  }
}

contract Mantle is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.MANTLE;
  }
}

contract Soneium is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.SONEIUM;
  }
}

contract Bob is BaseCCCNetworkDeployment {
  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.BOB;
  }
}

contract Plasma is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0xF61FE74Ec1cFbd9Ee8Bd27592D2EDEe0E2aA85Cf;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.PLASMA;
  }
}

contract Xlayer is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0x8a86927E3cf7309D74E504EBDb866903DBD11a1f;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.XLAYER;
  }
}

contract Megaeth is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0x4978E504322a18204bd3F90Af4f9C351741a8FF4;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.MEGAETH;
  }
}

contract Monad is BaseCCCNetworkDeployment {
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0x4C24fFe2Cb6dE5C55ef0cA8905c13b8508994D4b;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.MONAD;
  }
}

contract Tempo is BaseCCCNetworkDeployment {
  /// @dev Chainlink "AAVE Network Emergency Count (Tempo)"
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0x0Bd931F734D4fA4F6e7566225Ce02B19996D8Ff4;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.TEMPO;
  }
}

contract Arc is BaseCCCNetworkDeployment {
  /// @dev Chainlink "AAVE Network Emergency Count (Arc)"
  function CL_EMERGENCY_ORACLE() internal pure override returns (address) {
    return 0xEd288826d3c2Dbb962534f4085073931aD7eeC93;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.ARC;
  }
}
