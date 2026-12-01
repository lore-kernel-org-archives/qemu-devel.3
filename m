Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39575606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jA45IFuP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYQsQ-0000Rs-3T; Tue, 01 Dec 2026 11:38:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rnorwitz@nvidia.com>)
 id 1xYQsN-0000Nk-T1
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:38:44 -0500
Received: from mail-northcentralusazon11013023.outbound.protection.outlook.com
 ([40.107.201.23] helo=CH4PR04CU002.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rnorwitz@nvidia.com>)
 id 1xYQsL-0005Sf-J0
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 11:38:42 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L6joGOJBncSeYNwV4HgV71Fddb0vAfSWII6fSlEZKF8gcp3MtqpgHLsmgczgrH5xSIm/724rqALmriS1cqkjdJv7nwhTUnlJNJkHdEpl/NgEE7aArUBzNfjz+ydiYN8MA1syqTsQ8u7xlQdIuoQNXoCnEN8A5HPt2sAKHwj5i4ogfyra2NTWuspmwtPgFZ36pROd/onsIrDm/aHpQYWLVni36oz/0KRdUIGnjvymFrsaCY9NqXC5FZU2USSm7zCytJ/A5tpsGHyabTrPbiCz7QLSR2oyC6oAhO5BiflFrWT8nfPagWMGylntwyE+Zf6mWPaS35CgHR6R6nQnqmLq0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c/Wx3fPL1xGy8t021nlPA7x04HmbyYVUe1H8dDUclp4=;
 b=JIv5SAVUe7N5KHYr9tZrv6tM8rikwS4vMkq0CmRrjve4kbFw8AGpsq1wJh45W3WAXWpvNSwawHXVPH2m89DCeabUY7y0iwf1s78cniY6bDC+RZNGZcusu+GhBV5K9dzjh762+0vWmPPBI9IapANWV4iAKhpxpxsgYUEkwBV1v9/ahLyOO+3CyfImEEhDjN/eGNDsjDeM98JGXWjazFtWaP9gE7Fx6kPVQ5iYJZfKO8rpc/cCrY446d3T2WymLIBxGRjKW4z2NN/5ZE+m5N8ljmHP2Jq+0TGLZQAuN+NYfch5Mp5qJsq1KoWXatvujj9O7Bzc1uvkeJNyBIFvoaZ82w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c/Wx3fPL1xGy8t021nlPA7x04HmbyYVUe1H8dDUclp4=;
 b=jA45IFuP8Oey0UPGxBvBhNEBthvJx6uNFCq0B0P381UC7bGuHPnsJL1bZS+AArUIo1UbybINOhCDxlSy08dgg58lG+Lb3lnOP61hChU/Q77D0zi0oAIlRGBR/CzLlTWD2zYQolhQyJDFt74BWYPQfI+4Bsvo5Wd9UwLoxwuxeNKhquTWbkHT4uSWfAa1eBMcg7ck1h8gpVL4Vv3Cx8f07yXRd8Md48aMn5aISLlz0b3eChgnR6k46xV9dOjE9a75e0ymi4urgVZNSnbBGTyQhXRJWzEtBzI2Rb1j/WaO/KeT38b5IzGmNPl8D6s2KI1STfN18y5b9kRsq2xdgTnChg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN7PR12MB7226.namprd12.prod.outlook.com (2603:10b6:806:2a9::18)
 by CH3PR12MB9283.namprd12.prod.outlook.com (2603:10b6:610:1cd::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 16:31:05 +0000
Received: from SN7PR12MB7226.namprd12.prod.outlook.com
 ([fe80::c07d:130a:7def:6807]) by SN7PR12MB7226.namprd12.prod.outlook.com
 ([fe80::c07d:130a:7def:6807%2]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:31:05 +0000
Message-ID: <cca883a4-347d-4aff-8626-f040517d8f2f@nvidia.com>
Date: Tue, 1 Dec 2026 11:31:03 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] contrib/vhost-user-blk: drop duplicate
 g_main_loop_unref() in main()
To: zhaoguohan@kylinos.cn, qemu-devel@nongnu.org
Cc: "Michael S . Tsirkin" <mst@redhat.com>,
 Stefano Garzarella <sgarzare@redhat.com>
References: <20261201080332.81783-1-zhaoguohan@kylinos.cn>
Content-Language: en-US
From: Raphael Norwitz <rnorwitz@nvidia.com>
In-Reply-To: <20261201080332.81783-1-zhaoguohan@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BN9PR03CA0595.namprd03.prod.outlook.com
 (2603:10b6:408:10d::30) To SN7PR12MB7226.namprd12.prod.outlook.com
 (2603:10b6:806:2a9::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB7226:EE_|CH3PR12MB9283:EE_
X-MS-Office365-Filtering-Correlation-Id: 01f60ebc-2d4e-4d70-271a-08df4fc87ecf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|22082099003|18002099003|11063799006|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: ePWdeFBo4/Rkb7vwa/cOA9KzRPBuR531364cy+4XYL9ILBBTRecUk7E63JstFFYh61wkP+uIMEjisMuK+6cGXq/IiNuL6Hdr09TZhMkave8nfB9ObiBtXxonj65gYd2mqSrF4ZYEI9OvSDI7cfOSCuF3F5bAgLMmhTHq2WktO7/MDoIF5LzEzfcc1JjtBOIAinLdj0cIWZD5q+B1PpdLWtUircM1AdIkkwJMMJrAvVenDwYB3VE7AQw8vaR2Kms5eAAO0gAAo4Dfnp3rCPGqaWTI8+wsQSYTdPNiM8De29SRH+IVJDIwMem7pbxzRWurE/GnI14mrX6i7Eix3O+IM8wpSlnMQSUxF81lJvnYxI2dZ8DRbXEmVObjF+J2aafPmiYcoDFBSpQ1m/2qPd0NMylSrlr8Pbmg7XkvVNK4TsBqONK32e2x/+Sh0MM6/awCnAjq6YMZV4Br3BZdh5SCS6b7HgQokLRqYFYJQzWimJ1LKevu5E5oIdcUf/9LC1dn3M2tFc3zIh3KQPuCAZ5gSTBGWUfqPCDUJliJAzZ73Cu0PbjpFtoHLYPBLwQEe6zs0Q0Nq7rSTdp5INmzkJ0tfvK8FU7wJycAOESXyciIE/SAyNJ4OT8jHffrX05pOZlh6/KVm8+ggt+gE6CURUTKhBo0y//urtzHa7YUPrJpQXM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR12MB7226.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(22082099003)(18002099003)(11063799006)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N1pHMDZpc29aN2RtdWNhUUFZenROYW54RHovL0w4UitDY2FhZDlUV0hXNC9I?=
 =?utf-8?B?QmpabDEyeFBHTWsycUs2am8yOU5WajNmQjFleTR2dVpIWmF0QTFnM1U2RjBD?=
 =?utf-8?B?Nk96bFloeERrWkJrQTFSNUsyaW9nYjArWjlTaitoQ2FVZG1VTjUzN09jQStL?=
 =?utf-8?B?czV0ZWUvcWVmWVp6R1lpalBwUmFEY0VIZU5OVUlMRmN2T2NPeDk1Z3gwUlJj?=
 =?utf-8?B?V0t6SUJNaXJNQno0Vm8reE90dVB3WkNCVmxEd29LS3lEd0Zla3ZveHVEVlp2?=
 =?utf-8?B?Z0U0MXdjMmlJQ25IVnlmaktRcHBlZzloSjQ3UVZ6Q0lXdnJONkw4MHJIVVVB?=
 =?utf-8?B?eS9EZXd2Tnl4dm5FYmkrNHhxTDBaMWRteDVyY0szRTRoaTY0bjVjODFFTUQw?=
 =?utf-8?B?U3dRY0tRYjlWOCtnSkNYTDNOL2NMTG9vRkVLYXRqay9uNGM4MHBJZ25VcEhp?=
 =?utf-8?B?ODRWdWpPaG9Cd1ZVRFFMcjZKN0JSaWlRcjhxUWs5UklyOW9RTTRjdEJnUVJo?=
 =?utf-8?B?eVd5OXd6MXByV2s5T1JHVEwrMTh6TWhZSk81NWphY0RsTVBRZXJEeHJ0WGJN?=
 =?utf-8?B?b2ZUY1NHVlNUQ1lhbmFRZkRpMHZnV3hQWGtGeHhMbjJKUFpVMDlML20zYi9V?=
 =?utf-8?B?aUpMUEpmcVBVdmZLYTR6RWtUc0pSZmd6TGNtVzk0a1o0aWRFemo0ZXpVemkr?=
 =?utf-8?B?WUJEaW5LMks4TzZ3S1RWU0NXM05KR2FtT0dHZkZtNjBoWGhsdTVkN2ZGaW4x?=
 =?utf-8?B?eFFiMFMzamFHTEVGbW9QdnFmSzFyVmhsZDJhTlFnV01qQ0RXYlhkKzlQQTJE?=
 =?utf-8?B?T0lYQWpnekEzVk9HU2dWTHRNL2U4enlOQ2w3RmxnMWN4ZCttZ1hsWGwrUWUr?=
 =?utf-8?B?clp1UE1qWUhnbGVWbVpTUEl4alhFMTNLazlqUGs0ZldBOGVaY2p0WlFOdFFK?=
 =?utf-8?B?bTFnUXo1dGdRd1cyQnZCQWFxRlJxSE1yN3g0VGNRdEdyVUtTdmtaRjVYbDJ5?=
 =?utf-8?B?cWp6RkcvS1ZhcGEvSDNGR0VkbkRmNDZ1UVVkMXNYbk42VmZDZGFRL2N2L21W?=
 =?utf-8?B?Nld0cVJqSENkbHMwWjBRcElhOXlzSGMrUWFzNEpzTkU5RXJLV2JGdjhDSC9p?=
 =?utf-8?B?dTlmK3RTMVpQVWx0K2RLU0Yya2ZYS2JhVldJb1FyMmRldVkra2JQZDhwbEV1?=
 =?utf-8?B?bU9ac2txVElEY1R0UU45YzlVY2VJRDJ2UUZrdmZndHRvNlFhZ2xPSDVlc0dU?=
 =?utf-8?B?azNUY2ZaUUJ1ZzV3Ni9mU2hhcGZocWZKcU1BN0hmdzZtSFdabnh6NEtWWURD?=
 =?utf-8?B?djNpUThqUkxid1lwQTMwVmxsTjVjR1I4bWpHNXJ4UTNTYmxydEZxWUxjWlpY?=
 =?utf-8?B?YloyREZJTm1UWHRGR1M5eWhZS3lGd1BDMGlDNlBLbGNJUytCSjRzL2pkRXVJ?=
 =?utf-8?B?Q2lWQUE3VkgwcjdxcGxqTW5iekI0aG1GQW91OVlMdWFlUGtTKzBxL1R1czAz?=
 =?utf-8?B?VDluNkdkS1UwY0VQa05HY21wcjZKUS8vaXluQTlQcnRhUlo1STRyRmV6QS9O?=
 =?utf-8?B?Zkw3QWRaUkhmZ09EOGpObElhRmk3ekIxYWUzOTlUYUZESmZhS3dsU21zbjhZ?=
 =?utf-8?B?dDYyeGJKb3lVLzR5aVBHY0dkajE0cEZkYlNVa0lBY2VnNkJHRmJ1K3JLd2pZ?=
 =?utf-8?B?QnlJUzUxZWZ3L3hYcTFjZTNLYWtwWHJhTW9oekUxUE1DdzNNQmwzUGFIZG4v?=
 =?utf-8?B?dDJrZ1ZVOVhJTkFSRXZUMSsyd2grVEFIOTVDTTZzMXp6WEs4MkU2cVNJeDMr?=
 =?utf-8?B?QTZ5YnpYOVVzTmlzb0s4SHZRZjNvRWxzdzhKZ08vKzlaVU5EMG9oS0pxaC9h?=
 =?utf-8?B?azhLSTB3bWNTNG1yZHQ2OWRQeU1UUlRNZjdUK1ZmSG5kUnQwSERBcEQvQ2pP?=
 =?utf-8?B?amloVG54ZmozU2RBRGxpSG1FOGhWd1NkUVpXUjlvZG9oWEt6ZDZoYVZyRTg4?=
 =?utf-8?B?bTJXWmF2ZFA4VzVvWC9tbDhwZ1RWVVR3VVhXZkZLdFM3VE8rYkxrQXVteWZM?=
 =?utf-8?B?bGVuT3VGSEZNQmV3ek45NVk3UmxpdmR2VUprNVEyR2tjM1JqbU52cVpsWEpo?=
 =?utf-8?B?WnMyRUlKNTFDQXJhcWFGVnkvZnE2VG9LcHVZWUtGbXhzcEcxcGZ1R0dRdGJJ?=
 =?utf-8?B?dkFnbkYyaXlFYS9RdWNUL251TW1RVmtCaUtrYjQrME4weWMvN3JucE1rb0lT?=
 =?utf-8?B?V3k1OXlvSzJrMXZORzVXcjZETXN2cEk0UlJtdjdVZjUyd3ZqOWdUZ1o0YTJ0?=
 =?utf-8?B?ZHpVVHp0RUM3Rzg2c01tbVhtblJXUEhuQ2JJWFQ1clQyS0dRVWJ0dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01f60ebc-2d4e-4d70-271a-08df4fc87ecf
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB7226.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:31:05.2637 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CtXiDzK3YljkxAXdwp3of8pWGHXf0fgFKisCdgbCPw3Xkgqh30YG3VuFcIPx+SU8YJMuZXsx9I8jP2L66nDEqg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9283
Received-SPF: pass client-ip=40.107.201.23; envelope-from=rnorwitz@nvidia.com;
 helo=CH4PR04CU002.outbound.protection.outlook.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 SPF_HELO_PASS=-0.001, SPF_NONE=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/1/26 3:03 AM, zhaoguohan@kylinos.cn wrote:
> From: Khan Zhao <zhaoguohan@kylinos.cn>
> 
> vub_free() already unrefs the loop. The extra unref in main() only
> runs right before exit, so it is rarely noticed.
> 
> Fixes: 6620801f39f0 ("Implement backend program convention command for vhost-user-blk")
> Signed-off-by: Khan Zhao <zhaoguohan@kylinos.cn>

Reviewed-by: Raphael Norwitz <rnorwitz@nvidia.com>

> ---
>   contrib/vhost-user-blk/vhost-user-blk.c | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/contrib/vhost-user-blk/vhost-user-blk.c b/contrib/vhost-user-blk/vhost-user-blk.c
> index 6cc18a1c04f..ede6cfdb397 100644
> --- a/contrib/vhost-user-blk/vhost-user-blk.c
> +++ b/contrib/vhost-user-blk/vhost-user-blk.c
> @@ -655,7 +655,6 @@ int main(int argc, char **argv)
>       }
>   
>       g_main_loop_run(vdev_blk->loop);
> -    g_main_loop_unref(vdev_blk->loop);
>       g_option_context_free(context);
>       vug_deinit(&vdev_blk->parent);
>       vub_free(vdev_blk);


