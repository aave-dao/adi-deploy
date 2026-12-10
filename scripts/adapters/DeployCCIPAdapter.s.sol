// SPDX-License-Identifier: BUSL-1.1
pragma solidity ^0.8.0;

import 'adi-scripts/Adapters/DeployCCIP.sol';
import '../BaseDeployerScript.sol';

abstract contract DeployCCIPAdapter is BaseDeployerScript, BaseCCIPAdapter {
  function _execute(Addresses memory addresses) internal override {
    addresses.ccipAdapter = _deployAdapter(addresses.crossChainController);
  }

  /// @dev creation code + constructor args, used to predict the CREATE2 address in tests
  function getAdapterCode() external view returns (bytes memory) {
    return _getAdapterByteCode(_getAddresses(TRANSACTION_NETWORK()).crossChainController);
  }
}

contract Ethereum is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0x80226fc0Ee2b096224EeAc085Bb9a8cba1146f7D;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x514910771AF9Ca656af840dff83E8264EcF986CA;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.ETHEREUM;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](2);
    remoteCCCByNetwork[0].chainId = ChainIds.POLYGON;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.POLYGON)
      .crossChainController;

    remoteCCCByNetwork[1].chainId = ChainIds.AVALANCHE;
    remoteCCCByNetwork[1].crossChainController = _getAddresses(ChainIds.AVALANCHE)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

contract Avalanche is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0xF4c7E640EdA248ef95972845a62bdC74237805dB;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x5947BB275c521040051D82396192181b413227A3;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.AVALANCHE;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

contract Polygon is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0x849c5ED5a80F5B408Dd4969b78c2C8fdf0565Bfe;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0xb0897686c545045aFc77CF20eC7A532E3120E0F1;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.POLYGON;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

contract Binance is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0x34B03Cb9086d7D758AC55af71584F81A598759FE;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x404460C6A5EdE2D891e8297795264fDe62ADBB75;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.BNB;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

contract Celo is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0xfB48f15480926A4ADf9116Dca468bDd2EE6C5F62;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0xd07294e6E917e07dfDcee882dd1e2565085C2ae0;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.CELO;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

contract Sonic is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0xB4e1Ff7882474BB93042be9AD5E1fA387949B860;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x71052BAe71C25C78E37fD12E5ff1101A71d9018F;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.SONIC;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

contract Plasma is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0xcDca5D374e46A6DDDab50bD2D9acB8c796eC35C3;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x76a443768A5e3B8d1AED0105FC250877841Deb40;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.PLASMA;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

contract Monad is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0x33566fE5976AAa420F3d5C64996641Fc3858CaDB;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x76f257B1DDA5cC71bee4eF637Fbdde4C801310A9;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.MONAD;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

/// @dev serves only the Ethereum -> Gnosis lane, so it trusts no remote
contract Ethereum_Gnosis is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0x80226fc0Ee2b096224EeAc085Bb9a8cba1146f7D;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x514910771AF9Ca656af840dff83E8264EcF986CA;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.ETHEREUM;
  }

  function REMOTE_CCC_BY_NETWORK() internal pure override returns (RemoteCCC[] memory) {
    return new RemoteCCC[](0);
  }
}

contract Gnosis is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0x4aAD6071085df840abD9Baf1697d5D5992bDadce;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0xE2e73A1c69ecF83F464EFCE6A5be353a37cA09b2;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.GNOSIS;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

contract Tempo is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0xa132F089492CcE5f1D79483a9e4552f37266ed01;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x15C03488B29e27d62BAf10E30b0c474bf60E0264;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.TEMPO;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

/// @dev Ethereum adapter for the Tempo path, with a higher base gas limit for delivery on Tempo
contract Ethereum_Tempo is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0x80226fc0Ee2b096224EeAc085Bb9a8cba1146f7D;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x514910771AF9Ca656af840dff83E8264EcF986CA;
  }

  /// @dev Tempo CrossChainController, from deployments/tempo.json
  function TEMPO_CCC() internal view virtual returns (address) {
    return _getAddresses(ChainIds.TEMPO).crossChainController;
  }

  function PROVIDER_GAS_LIMIT() internal pure override returns (uint256) {
    return 700_000;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.ETHEREUM;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.TEMPO;
    remoteCCCByNetwork[0].crossChainController = TEMPO_CCC();

    return remoteCCCByNetwork;
  }
}

contract Arc is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0xB79791184973589c38e114D43Eb8E4588C283A18;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x76a443768A5e3B8d1AED0105FC250877841Deb40;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.ARC;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ETHEREUM;
    remoteCCCByNetwork[0].crossChainController = _getAddresses(ChainIds.ETHEREUM)
      .crossChainController;

    return remoteCCCByNetwork;
  }
}

/// @dev Ethereum adapter for the Arc path
contract Ethereum_Arc is DeployCCIPAdapter {
  function CCIP_ROUTER() internal pure override returns (address) {
    return 0x80226fc0Ee2b096224EeAc085Bb9a8cba1146f7D;
  }

  function LINK_TOKEN() internal pure override returns (address) {
    return 0x514910771AF9Ca656af840dff83E8264EcF986CA;
  }

  /// @dev Arc CrossChainController, from deployments/arc.json
  function ARC_CCC() internal view virtual returns (address) {
    return _getAddresses(ChainIds.ARC).crossChainController;
  }

  function TRANSACTION_NETWORK() internal pure override returns (uint256) {
    return ChainIds.ETHEREUM;
  }

  function REMOTE_CCC_BY_NETWORK() internal view override returns (RemoteCCC[] memory) {
    RemoteCCC[] memory remoteCCCByNetwork = new RemoteCCC[](1);
    remoteCCCByNetwork[0].chainId = ChainIds.ARC;
    remoteCCCByNetwork[0].crossChainController = ARC_CCC();

    return remoteCCCByNetwork;
  }
}
