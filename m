Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315C8606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fdMlBbpz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdOh4-0004p6-Kf; Tue, 15 Dec 2026 04:19:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avihaih@nvidia.com>)
 id 1xdOh0-0004gR-Ae; Tue, 15 Dec 2026 04:19:30 -0500
Received: from mail-westusazlp170120002.outbound.protection.outlook.com
 ([2a01:111:f403:c001::2] helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avihaih@nvidia.com>)
 id 1xdOgw-0003uD-RH; Tue, 15 Dec 2026 04:19:28 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iKsleqU63HwOuF4310TZqoGVDPikwfLfVw4J3H9MFOa4cvxDP0/b0LJpTOhCH+d/dcD3mn/BHOWI/wApjPuu60rare75Nqt6yk+rnAxPNyxipixETge257QRW7V3LeDUhN4ah2S6xcqJMEy3zEZY1krFZpkvdSK52QHTdfw7Rus1m46Hloe1ApmAlH/GBM4PGD5U2EefStN8LDnlZNQwIrWABJJhocUn4Zrcmz3lyMBBQR8AgDWIvgEJPPHL5cOkXUUXmZtVEgGwfeN5jFtMMEXdGWywed/zPpHEc34FKl0jW5LLE6mE87UkMIL8KDx2He3/5nEySv+iFvkqmR6d5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=79zAyrW6/la2LU+I3K1Axhr9L+/a68ydwbjTTvHofUU=;
 b=c0+TvIbeCnLqoFtSKeQyzI2k1rEJp0DFKmIaxm+RGviUifLh2Qs6qOSpqZJf8XcVbYgNtRv2NqXpOvbf73bc5yNJSw2LalLL/WVU4C6wDBkr8CiKY+6268d/zyhy3Pa8hbzrFPus7S4H9MIR4j4Z/Jrq5/hZCIkKrjb0tbwJg3m/aTzmB+t9eONyPSCpqCF3FkSfIEpIENk1RGZFnMMW1Rmd/Vx6qsjgeztYPuEOzn9DJ4nbcJ9qkCWrDouO+Zt2RMhzn8jnnHHAhBtayCKN0pYIVk3sop2xauRSsZ3MnCCgPxjmjqSOKPFMwoolLuncOFt5u/LyJgnpQcCk85EUZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=79zAyrW6/la2LU+I3K1Axhr9L+/a68ydwbjTTvHofUU=;
 b=fdMlBbpz40U+q0LPMA5RFAez3c884BOV6kn1UcCgEa2IlNxcb5QpKXZ3o2SAFxOkYFtvNlejyB4QcqWIf/UChYGzE0Zm8tbUsCCRlXIZovG83D5U+Jyan4e7JP5Zhg2uDnX1+mhdx4wrjwG9DAPsHDXftzh2J5cFVhyKpKylJXKcCZAH5nmTWMkESyscmohpDYHB0S/yg1UK0yaUyiRgt9WjAhgm165FwiROSM58xwRAy43EclF6hAzowYjE6SCB+ojyZDpFQ5eA9w4YbsPKIZVcyNnDA71xU2wAjgqzaJ+pttRSoXiogyUBn2ZAu+I4Eql2PLQD9HzNbMWNlLnvnw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5119.namprd12.prod.outlook.com (2603:10b6:5:392::10)
 by CH3PR12MB9028.namprd12.prod.outlook.com (2603:10b6:610:123::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 09:19:18 +0000
Received: from DM4PR12MB5119.namprd12.prod.outlook.com
 ([fe80::261:eff5:d149:2d56]) by DM4PR12MB5119.namprd12.prod.outlook.com
 ([fe80::261:eff5:d149:2d56%6]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 09:19:18 +0000
Message-ID: <590391b6-a17a-4786-8180-d6f21c28950c@nvidia.com>
Date: Tue, 15 Dec 2026 11:19:09 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/13] runstate: Start/stop interrupt controllers
 before/after ordinary devices
To: Peter Xu <peterx@redhat.com>,
 "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Glenn Miles <milesg@linux.ibm.com>,
 Gautam Menghani <gautam@linux.ibm.com>, Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-devel@nongnu.org,
 Narayana Murty N <nnmlinux@linux.ibm.com>,
 Stefan Hajnoczi <stefanha@redhat.com>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
 <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <6c2fbd20-7631-4780-92ba-f34b1fc37b49@maciej.szmigiero.name>
 <ayBUFcXusABEyP6X@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Language: en-US
From: Avihai Horon <avihaih@nvidia.com>
In-Reply-To: <ayBUFcXusABEyP6X@zhexu-thinkpadt14gen5.rmtcaon.csb>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0013.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::7)
 To DM4PR12MB5119.namprd12.prod.outlook.com
 (2603:10b6:5:392::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5119:EE_|CH3PR12MB9028:EE_
X-MS-Office365-Filtering-Correlation-Id: 7e10b5bd-7c19-4f60-55ce-08df5a8c7ef0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|7416014|376014|22082099003|18002099003|10067099003|261009223027099003|261009221727099003|261021123027099003|261009223327099003|261009221227099003|261009220027099003|261102123227099003|261026140227099003|261021135927099003|261026121527099003|261021121427099003|261022115727099003|261022075727099003|261022105027099003|261028144727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: ItCUXCycc2zTCIEBijKWgOg7v9Cgcknu420VpVdNQ43S87WSCoaLCZB6DuZUWDGQdUNO6HqjAXgaHVqxVlgDTBdVgFSKiUUT3GahOaSK/mE6/NZsHM0ebcR31ud5oxMuhsXGqlmL0NQ8soU+H5AoXhV7btqXC7cZYJ11g0FAztFGhdNs1N01XvYvloRm8WIYmd5c21PXWyoA7iUFoJk8EipU62s44rxEngmvABTwJilP8xev5RpHxCwxlwstOdGdA1SpVbWtkGA45vEPGXu3kt9qlWveV8BmnSmPnyF5X9nW/z8/dTAAA36xk7sVgSumrfm4jgTJJCixBbUSqsrxxqHYsjSB8N4kE7knfLPtK/HPSeDowpSLBKRS0SDo8d5Z9WeVLIIhEnNIqFr5m6JHrnqiL8vBtkLGl+/uhETTYHewpFPJqDW3O5aru315PyLSB3o6+rPI43981HxklTtkBwG72h8lVnVAlWc7rHf8uSrOv3fvx6D0pewSUk0WBQwscCGXEsijpnbC1ltMCI2WLk9mOwvJfgpXbLcNdP2uKZZ/egSkNUvq9NTQ/TwBxQWfvi3JegPsdup4UL8VTtIBbZ9cBmCIVAOQUaM5yFCyJ8NfB2sxxv5Nwv7bxT1CXT9I
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5119.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261009221727099003)(261021123027099003)(261009223327099003)(261009221227099003)(261009220027099003)(261102123227099003)(261026140227099003)(261021135927099003)(261026121527099003)(261021121427099003)(261022115727099003)(261022075727099003)(261022105027099003)(261028144727099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bkJ4bkZXbTk4RmozSkJ6Y0RFS1lxQXdwd2YwbE1DUG55TDdpcEx3aUgxQTds?=
 =?utf-8?B?eXVYUTF2cEJDczJldUJwY2N3cUo3Q2lQZjlsREszR09xOHpGYVB0dVZQeTJx?=
 =?utf-8?B?WTZ2NUpPWDYxdHNyYWg1TldZREFjSFhYdy82M2N2WmlnUDY1RjZJRUdXc3VB?=
 =?utf-8?B?R0srK1Aya3AxT2trclpidkY2U0EweC8rb0FtOTRjYnRWN1JSK0xFV3ExcDNG?=
 =?utf-8?B?T24zcURSenpNMGNjeVZ5cFUrNzFhSUlma0V2Um9tcDRRK2x0SHhwZlp6UDU1?=
 =?utf-8?B?amhteXNQbUcwYTBqbnJrTWpxeGlhemVMcmg3emhLZGI5U1ZadzNuUVY4ZFFI?=
 =?utf-8?B?ZElhVy84d2RtL1ZiOFNaZWtDWmxWK0NaYjgxL0lmRCtWaHdBS3VPSk8rNDh5?=
 =?utf-8?B?OXQ4a1Y4cDBPdVlWMk96OVpSUnNJZmE1aUJJcG5IYVpBMzcrOG9iS1RjUTI0?=
 =?utf-8?B?VjhoNkMwaFJ4b0NaMzBwdnVrR1FJbTJ1ZTRzeU1CN0VVV2FIVDZsQVQ5SmpX?=
 =?utf-8?B?WTZrNklWbG9CSE4wc2FjSjB6YmNaUzVuZTJlck9MZ0krajc3Uk8wUDFCSjc4?=
 =?utf-8?B?MG9WcnR5VWpYaTRFRTJVQTV4VEZ1bTE1cXJseTFCZ2tiUmZaSEtUYnV4dkZs?=
 =?utf-8?B?WnNqdEsxbXVQclgrakxmcmdYWUcySVJ0NGU5emVsRjNOV2ZvNFJHOU5VWU5x?=
 =?utf-8?B?bUhJL0hzZEt3Vlc2V0hLRXk4endLTzNlUGJCTitSUk9reGhCeWIrS1YyS1hU?=
 =?utf-8?B?aEpML2MyRVBTSXRTTGFKRUpaZEVLbzhSQXdUdzBnQStKSmZFNWJyOVhNZWZW?=
 =?utf-8?B?Ym5VNzFrNUNiY2Fpa3RSamV3SFg5QVBrc084MUc3VW1LclJFc1FjUEoyb2pY?=
 =?utf-8?B?WjhNVUJXK1JlYnFJdnV0Mk0xZVkzSk94NkVGSERxTDhLOVVRZUtWL1dEOUtL?=
 =?utf-8?B?OXQyeERZUzFLWUZpYlR0ZjkwUFFOc3lsNUEzb3c5V3RqejlKWkJFL0tkeVZG?=
 =?utf-8?B?dE1JMjBhYTQrcS9xeTBRRDkydExCWlQ4UWI5UjgvM3Y2SjZQakx0U0ZlK2lU?=
 =?utf-8?B?czMwK0J2MlJ5WUFLcHB0clFLK1NFVVh0N2VxTzV6MkIvOEsreW9SSmxDa3Y0?=
 =?utf-8?B?SmUyTmNjTXd5dm1ONDd3S1RhMlVtdnFhMUNMdDNQbkRkU2xkU1VEejd5N3Bl?=
 =?utf-8?B?bHFJK1R1bmtqUkhIdkJ0QkRsSUMyVmFDRTNRRVNKTGFXeFlEZjFLbFhGdkY0?=
 =?utf-8?B?WEgrbzc4MjFreHlHWTZGWDRoRGg1a1dyU1ZjaTdmYVE3eUtUWmt2UkQyanFy?=
 =?utf-8?B?a3RndHFkY3MwVDU2dEJFbHBmU3FZWnk1WHZTMWJPMkJJakg1NWFQclpEbytp?=
 =?utf-8?B?dlhUOFllbnVsQ1kvY0M4aU90ZzQyTFFkeGQzQm1hNC9WTmc0TDd1VHRkRlVB?=
 =?utf-8?B?SERsNXh6Uk5KclAxdGthUGsrcUV5RFEzQzlKYUdXeFFwYlZSRndHa0Z2ODBr?=
 =?utf-8?B?TDdVZ2lUNHAwL1JjNUNxVlFQd1J3Zkl1Q1cySXVHNi9BbkpYK3JmV21uaEcx?=
 =?utf-8?B?VkdQQklhT3VUS3JqN3BQMWhGNVRLa0pUV0hvMUZ2aHNHeFc4d3BXYk0xa1ZV?=
 =?utf-8?B?ZmN0b2lVajFXTEQ4NXFkRWdZQUlJUEJXMWc5L1E5ZmFzdy9LMFF3c2tCYTVs?=
 =?utf-8?B?b2tuWWJTRUZxRzgzSlFxOTZoYy84R1pSNXdvMzFlQnIxN08rV3dySUIrN0Jx?=
 =?utf-8?B?bkVuSTd0bnp4UzBSQ2dmRlREckNxOUczdFI5ejQxMjZkMUlPMHlSSHRVYXVT?=
 =?utf-8?B?QUFqZzJ4SnJLeVZTdjNrUzM3TXBrN2VEU3ZrTnV1MWpZVEdMbURmUUlIMjJP?=
 =?utf-8?B?MjR3UzJZRXZsRGV2eEpnb1FIRk1mMkNOU1IwejVQbVNOUmxwdmszRUNxTysr?=
 =?utf-8?B?NERtQ0hFVkhTTzd2bEh0RzBTNlppTVdiUGZ3QkZNd2dEU3Mzc3VlYXhSUkRP?=
 =?utf-8?B?SXhybG51L25Gd0Q2YzUzdlNpSW9VaGwwNHlHbzJQcXNWcFNmRXFySDl5ZnJN?=
 =?utf-8?B?eVZQaDN6bnRkQ2g5YWtuUG0zV0svVmI0UDBwTWtJdUhkR2krY0UzS2ZmQUlu?=
 =?utf-8?B?L3JUanJvNWh1eEo0QVFUSGIzREtZcDBBd3c1MHExVFNMUEhXR0NDWHVkM0Zp?=
 =?utf-8?B?MFlBRU85eTRoQkRJdzFETFVJWitMZlcwSFNGUVJCcWIvRG9KVG5BTVR0QlI4?=
 =?utf-8?B?cWNKRnd2M2dDSm5sNlNXejJXS2hPMjZQaDNOMDJNOTRVNnhaRndnTFNKTFFM?=
 =?utf-8?Q?P+FbHIyMHuYkwNH18r?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e10b5bd-7c19-4f60-55ce-08df5a8c7ef0
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5119.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:19:18.4131 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rayUhUFSOWMnxoNua0ciTfcTZs6zUMIlhoge45C86ypM0mqYdYrmtYFCTMkU5B3Mwh3IuTPeADIGu/JMaeOpKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9028
Received-SPF: pass client-ip=2a01:111:f403:c001::2;
 envelope-from=avihaih@nvidia.com;
 helo=SJ2PR03CU001.outbound.protection.outlook.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FORGED_SPF_HELO=1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 10:39 PM, Peter Xu wrote:
> External email: Use caution opening links or attachments
>
>
> On Wed, Dec 09, 2026 at 10:19:45PM +0100, Maciej S. Szmigiero wrote:
>> On 8.12.2026 22:25, Peter Xu wrote:
>>> On Fri, Oct 23, 2026 at 09:16:18PM +0200, Maciej S. Szmigiero wrote:
>>>> @@ -813,8 +803,12 @@ int kvmppc_xive_connect(SpaprInterruptController *intc, uint32_t nr_servers,
>>>>        memory_region_add_subregion_overlap(&xive->tm_mmio, 0,
>>>>                                            &xive->tm_mmio_kvm, 1);
>>>> -    xive->change = qemu_add_vm_change_state_handler(
>>>> -        kvmppc_xive_change_state_handler, xive);
>>>> +    xive->change_start = qemu_add_vm_change_state_handler_prio_full(
>>>> +        kvmppc_xive_change_state_start, NULL, xive,
>>>> +        VM_CHANGE_STATE_PRI_HIGH, VM_CHANGE_STATE_DEPTH_XIVE);
>>>> +    xive->change_stop = qemu_add_vm_change_state_handler_prio_full(
>>>> +        kvmppc_xive_change_state_stop, NULL, xive,
>>>> +        VM_CHANGE_STATE_PRI_NORMAL, VM_CHANGE_STATE_DEPTH_XIVE);
>>> So this is one example I start to question myself, on why we needed this if
>>> we have the depth info.  I meant, why we still need to specify two
>>> different priorities for a same type of device.  We shouldn't.
>>>
>>> The depth is exactly the info needed to solve this ordering problem.
>>>
>>> I believe it is because we do priority-first approach, which makes sense
>>> when we only think about VFIO and its trick on threadify the state
>>> transition.  But then it stops making a lot of sense here.. and then it
>>> also makes these changes very weird, requiring different PRIORITY passed
>>> into vmstate handlers, and split start/stop.
>>>
>>> So I'm exploring if we can still make it depth-first, then such issue
>>> should go away.  At least, avoid specifying different priorities.
>>>
>>> If we go back and think about the VFIO problem, it's fundamentally not
>>> about priority, it's about asynchronous.
>>>
>>> So I have another thought.  I apologize if I'm asking different things
>>> during review, but essentailly I'm thinking with you together to figure out
>>> the right approach, and it looks like the problem isn't that trivial to
>>> notice what is right upfront..
>> Figuring out all possible ordering dependencies between various VM state
>> change handlers for this v2 took quite a bit of work...
> Thanks for looking into all these.  I hope most of the hard works were not
> really wasted, because the next version needs to be done on top of the same
> understanding, which was the most important findings.
>
>> Hopefully this new overall design will turn out to be the final one.
> Let's try to discuss more thoroughly before doing anything.
>
>>> So... How about we don't introduce priority at all, but instead this?
>>>
>>>     (1) Provide async support for vmstate notifiers
>>>
>>>     It means, when an notifier->async is set, vm_state_notify() will create a
>>>     thread, let it run, and move on running all the rest notifiers with the
>>>     same depth, then before moving to the next depth, join() all the async
>>>     notifier threads.  We should likely declare that no BQL is allowed or it
>>>     doesn't make sense doing async at all (and vm_state_notify holds it).
>>>
>>>     (2) Merge VFIO's prepare_cb() and cb() into one async notifier
>>>
>>>     In the notifier, it needs to do the trick I mentioned while discussing
>>>     with you on v1, roughly:
>>>
>>>     [1] https://lore.kernel.org/qemu-devel/ah86Z0r5sMnxwgo-@x1.local/
>>>
>>>     There, sem can't work because we don't have the main thread doing SYNC,
>>>     so we need N vfio threads sync itself, start with moving to P2P, all wait
>>>     on vfio_p2p_done_event, then moving to PRECOPY_STOP together.
>>>
>>>     With this, we can also drop the prepare_cb() completely from the notifier
>>>     core when doing this, similarly like what this series do, but without
>>>     introducing a new priority concept: just do it in the same notifier with
>>>     the sync trick above [1].
>> Unless I missed something we still need prepare_cb() (or its equivalent of
>> HIGH priority) for implementing the old non-parallelized
>> (x-migration-parallel-states=off) mode for benchmarking/debugging/working
>> around bugs here and there.
> Can we drop it directly and compare between branches?  It would be good to
> hear from Avihai on this if he can comment.  It was a nice debug feature if
> trivial, but not justified to keep the notifier API only for that if the
> concurrent approach is always better.

Hi,

Sorry, I've been busy with other stuff and couldn't follow all the 
details, so please bear with me.

Indeed, device state transition can be a delicate flow in FW, so I can 
imagine it'd be useful to have an option to run it serially for 
debug/testing purposes.
If you want to drop the prepare_cb() from notifier core, maybe we can 
implement a VFIO-only serial flow through the notifier->async()? E.g., a 
lock internal to VFIO?

Thanks.

>
>>>     (3) We need to enable special depth variables similarly as what you
>>>     proposed
>>>
>>>     Perhaps starting with throttling qdev_get_dev_tree_depth() to only allow
>>>     returning 1<=depth<1000, then we can reuse anything <=0 and >=1000.  Then
>>>     we should define:
>>>
>>>     - IRQ chips, etc. to use -1/-2/... as you suggested
>>>
>>>     - VFIO may need to stick with some constant depth to make sure when
>>>       different vfio devices exist at different pci depth they got properly
>>>       ordered, say, all with depth 0 enforced (or -1,-2,... but needs to be
>>>       lower than irq chips)
>> This assumes that there won't ever be need to strictly order VFIO devices
>> against VFIO devices at different qdev depths (besides making sure that for any
>> two VFIO devices in the system their second state transitions will only start
>> after their first state transitions finish) - since their qdev depth will now
>> be effectively ignored.
>>
>> Or thet we won't need to strictly order in the qdev tree depth VFIO devices
>> against non-VFIO devices that have VM state change handlers.
>>
>> To be fair, these two observations should not cause problems in the current
>> QEMU code AFAIK - just making sure that the trade-offs with respect to future
>> enhancements are noted.
>>
>> Also, there are still handlers registered without explicit depth (so
>> effectively at depth 0) - I presume these should still be ordered with
>> respect to VFIO so VFIO should really be at depth 1.
> The question is whether those depth=0 notifiers need to be ordered at all.
>
> I had this impression that they're depth=0 only because they never cared.
> But it's a good question asked now.  So IMO one way is we ignore them until
> needed.
>
> Now thinking again, if the initial problem was only about iothread and so
> only that scsi bus & device depth matters:
>
> https://lore.kernel.org/qemu-devel/20190620173709.14753-4-stefanha@redhat.com/
>
> Then I wonder if we can assume that most of the rest do not care, and then
> we can also explicitly define the depth always, even including the iothread
> problem, where we can define depth for the scsi bus and scsi device.
>
> The point is to avoid a mixture of definition of depth to be either one of
> (1) qom depth, (2) custom.
>
> We could break things if some silent dependency introduced after Stefan's
> depth work, but then we trying to maintain old behavior forever will also
> be a burden to QEMU.  I actually now slightly prefer doing it the right way
> we think.
>
> If so, it'll be clearer IMO, comparing to hard-coding depth for VFIO, which
> I'd confess is another way of hack that I proposed before..
>
>>>     - backends (net, audio, etc.) to be 1000
>> For the net backend, this will reverse the ordering versus the virtio(-net)
>> handler.
>> Looks risky, so net handler may need to go between the VFIO depth and qdev
>> base depth - so if VFIO will be at depth 1, net will be at depth 2 and qdev
>> depths will then start at depth 3.
> This sounds more like the depth isn't the best solution, and I wonder if we
> can just define the depth completely and avoid using QOM depth.
>
> Let me loop in Stefan in case he would like to comment.
>
> Thanks,
>
>> There are also some handlers that currently use 0 but will probably need
>> moving to 1000 too as they may do DMA: USB EHCI, virtio-rng...
>>
>> But this all can be done.
>>
>>> Thanks,
>>>
>> Thanks,
>> Maciej
>>
>>
> --
> Peter Xu

