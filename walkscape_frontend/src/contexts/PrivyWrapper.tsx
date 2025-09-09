'use client';

import React from 'react';
import { PrivyProvider } from '@privy-io/react-auth';

interface PrivyWrapperProps {
    children: React.ReactNode;
}

export default function PrivyWrapper({ children }: PrivyWrapperProps) {
    const appId = process.env.NEXT_PUBLIC_PRIVY_APP_ID;

    if (!appId) {
        console.error('NEXT_PUBLIC_PRIVY_APP_ID is not set');
        return <div>Error: Privy App ID not configured</div>;
    }

    return (
        <PrivyProvider
            appId={appId}
            config={{
                // Appearance customization
                appearance: {
                    theme: 'dark',
                    accentColor: '#3B82F6',
                    logo: 'https://walkscape.app/icon.png',
                },
                // Login methods
                loginMethods: [
                    'wallet',
                    'email',
                    'sms',
                    'google',
                    'twitter',
                    'discord',
                    'github',
                ],
                // Wallet configuration
                embeddedWallets: {
                    createOnLogin: 'users-without-wallets',
                    requireUserPasswordOnCreate: false,
                },
                // Network configuration for Somnia Testnet
                defaultChain: {
                    id: 50312,
                    name: 'Somnia Testnet',
                    network: 'somnia-testnet',
                    nativeCurrency: {
                        name: 'Test Ether',
                        symbol: 'tETH',
                        decimals: 18,
                    },
                    rpcUrls: {
                        default: {
                            http: [process.env.NEXT_PUBLIC_RPC_URL || 'https://dream-rpc.somnia.network'],
                        },
                        public: {
                            http: [process.env.NEXT_PUBLIC_RPC_URL || 'https://dream-rpc.somnia.network'],
                        },
                    },
                    blockExplorers: {
                        default: {
                            name: 'Somnia Explorer',
                            url: 'https://explorer.somnia.network',
                        },
                    },
                    testnet: true,
                },
                supportedChains: [
                    {
                        id: 50312,
                        name: 'Somnia Testnet',
                        network: 'somnia-testnet',
                        nativeCurrency: {
                            name: 'Test Ether',
                            symbol: 'tETH',
                            decimals: 18,
                        },
                        rpcUrls: {
                            default: {
                                http: [process.env.NEXT_PUBLIC_RPC_URL || 'https://dream-rpc.somnia.network'],
                            },
                            public: {
                                http: [process.env.NEXT_PUBLIC_RPC_URL || 'https://dream-rpc.somnia.network'],
                            },
                        },
                        blockExplorers: {
                            default: {
                                name: 'Somnia Explorer',
                                url: 'https://explorer.somnia.network',
                            },
                        },
                        testnet: true,
                    },
                ],
            }}
        >
            {children}
        </PrivyProvider>
    );
}
