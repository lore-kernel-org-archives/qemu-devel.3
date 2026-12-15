Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71433606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=HFv8EOEv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdR8x-0008WN-T9; Tue, 15 Dec 2026 06:56:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xdR8s-0008Ve-RI; Tue, 15 Dec 2026 06:56:27 -0500
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com
 ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>)
 id 1xdR8q-0006eQ-RU; Tue, 15 Dec 2026 06:56:26 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i35MBf3J5XO5+11n6lzP57EJDrmaiPVauy8ktK3plnbriWlqH9zGGl/isRPeJmBKW8HqdusdClFS5knoUFvIUeyQRcrI/lrgTlSx+Oysiq7rR5cS3RCt12UiHF92g4Qosf8ROm1b1Qvx5+SaTj70JDmTuX/C0l12nJFt1kc6I1AvQIVi8cRNZIThXLCrVpR8FrXPynOKTE0cJAcVMB827P6KoQ6u+06yzPpKrcV6PfF9+dkElnFfaVw2n8MkkXsyH93nf8ABR9CkXTOxl44eowG/Zgf/wjMNIATZ/cZSFaqQYYhSUOFrYqt+CyQWhyKy8lHYYWoQ+PtvNKxTT42AgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NXesp/jPZQAAFCLY1rut2x9QXVXoNPdFBw/9TrqyziA=;
 b=xsvAY5iAgt5gtD4UMRSf4m5NkIVy47r6xG6UjLbQi49d1Od3WTmXtkWuBDzKCo3n7qg/yOBongGD2ASkJEdUGSHvFpWYEzLAgyQpmMfXI2mMniR8R7UaH+DgakJjFdp8kuxV2F53cURAEVFY+kHMczmB85fwU6GGndscq5cPPXKz0qgbORBby5Eiag6y4JlVU8AfYqkygWmY/fxGJkWd1ubveJc57zmMf5Ujl1Kyk/fZPaoaujASU6HpDynBwMbbqQxU6oajaY9+LCpiFuEYUATZ+uVYv7DVmTH7uSvEI/1yIwZYzMNAmq0ZswKeRyfeK7DZkUcU36JOHSxRv2GD4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NXesp/jPZQAAFCLY1rut2x9QXVXoNPdFBw/9TrqyziA=;
 b=HFv8EOEv/eHyTzPc8Ht5PjQbKfkLKhMxNw4KdQBwnfoqZujx1bsFAhaU0r2eZFoIH9SHxYk3V6x7wImzS2+gJyNVZdadQxmlpIqMKsMX/tPfcpGY72vF4qOEca40jr2S+1wskPNwZoGuBWNNPDOcrHee/Xa9gF9SgAiCYPTOcUniivRT2ZlJoHFBjSx3MYQodK1qOB58k0vBnlTIZZ4iwOC/BPIDtblFtME9nUoE64X2LJVLe/DQt4vGFRfAVm1u8GAz9D0IaxrbwvV80sJ9pngfbPI4NGYs0W1yDBoId9TSsd+07GZOpvD39KOMIKVqFrtWCUUO9M22xRarfoVqGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by MI3PR08MB331644.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 11:56:20 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 11:56:20 +0000
Message-ID: <3fc39347-0ae7-411c-b8c6-7dd5497498c8@virtuozzo.com>
Date: Tue, 15 Dec 2026 12:56:18 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/5] migration/postcopy: report destination states only
 after the run state change
To: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org
Cc: Peter Xu <peterx@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Juraj Marcin <jmarcin@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 Eric Blake <eblake@redhat.com>, Kevin Wolf <kwolf@redhat.com>,
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org
References: <20261110183257.2930908-1-den@openvz.org>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <20261110183257.2930908-1-den@openvz.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR03CA0047.eurprd03.prod.outlook.com
 (2603:10a6:803:50::18) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|MI3PR08MB331644:EE_
X-MS-PublicTrafficType: Email
client-request-id: b0c4f16b-7c1d-4373-8b42-e2b6370acd61
request-id: 18cd1039-f945-41da-d2b7-08df5aa26ec3
X-MS-Office365-Filtering-Correlation-Id: 18cd1039-f945-41da-d2b7-08df5aa26ec3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|7416014|1800799024|366016|376014|23010399003|56012099006|5023799004|6133799003|22082099003|18002099003|261022105027099003|261022075727099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261009221227099003|261026140227099003|261021121427099003|261026135527099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: +YqkPFbG8SD9ecMdk5/X0xIVDOkPAcJF21hiQxYVsQI1pZHG3/c4Ldb7Pgmht2GC+P4Fvw+EJSvIBpBN964+Zo1B8HgAshpWbuer7yO4FpH1qAw4NmfeFjsJXeT6WcYRUSv+YzX4rlkq/fhgqj4l0tC9BpAUY73dFdBIC1IPyj7TBPPKtND72Fs++AHQDCrvnngsWWRnFbGB0hOxr1akB/8fS22r3+IGeBcPyEZUbtjg32dq8OO9S+hgDn8xNqqRXirlOPp1ZlYyraH15GZ/lLGa0CKDOCEMVRJb4LjiU3p2LegsF0zIUG87qVQYrL3fdgwas0nT++AabrdhybGQ/B/P3B8M3ixXJgp1j6ssf7Da0eGmhYrb88/4jGV1pyury6j5ASG1rSPrkvze245ULNrC7OJMaOp6oOvRoWDcuZQ5jLMDNwbFRNpDpmF+fnlDw1GdqxLch8ENRdBJZdouyyH3Mx68XJjR2ZzMXkQdupdFwYGtk/XRQuyhTblHX9XNAg9tDravvCU2hCzSOtkzl0vGQyX2NP63q9wpjp4jUgTK7DxlF98GsX9Eb2lwMxvVY7CIf6MY29ag89Alyg4Gt/dp3GC7sQKxGIolhvVlVJ/aesaRppy9/X+iQr/kCSoP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(7416014)(1800799024)(366016)(376014)(23010399003)(56012099006)(5023799004)(6133799003)(22082099003)(18002099003)(261022105027099003)(261022075727099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009221227099003)(261026140227099003)(261021121427099003)(261026135527099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U2xFRCtRelhPbTdGTCtZd2FOMjEyem8rN283NDJ5SFl6Y0UwWnFVampFK2pZ?=
 =?utf-8?B?aXZRUFB3dEg4bkNKU05CaDBwUTZIS3JTSEtZeHk0Y3ZpTDNLdFFzSFVhdkdy?=
 =?utf-8?B?U1dwb0F3dTI1L1I4NmRFaWlNMHpqZWdQQkxBdDNwUWQ2dS9pVHFBUFdLZFBr?=
 =?utf-8?B?OU9KaHRpS21hb2tqQXByelF6M0I3K0hZUFkzNU9tclNiNlZrajZUdWo3Q2hB?=
 =?utf-8?B?aE1oc1l1VEllTjk2KytPdFpBQldEY0xlOEFsc2lmZ0t4YTh4cmJPOFJ5RWt6?=
 =?utf-8?B?bENSS2J2SEtBeDJIczhkNGtZVkhuUFB1bkxkYmRzdHZUV2kzSTRCb2NiQkN2?=
 =?utf-8?B?WTN3QkZrZHBYT3BNTGhkazB5bHQ1WlZVejVMdXh3MGRDZU1Yd0xpWDNtdzNs?=
 =?utf-8?B?TmFMd1FMYWwzVzBwQXVxd0NudmNia3hYV0t4S0Nub2ErMjdQUEMyS1hHKytl?=
 =?utf-8?B?Tk1MYkJYNEMybDJaVzJmS3NGSnBIdTRnNFZtRnFZeFR0UExLTmVrQi9lT0Fs?=
 =?utf-8?B?UHY3dlZZUFI2UU0xdmJ3d2kvZFArMzVnSjFxbit3aEdkQlU3QzRhYkxES1JY?=
 =?utf-8?B?T1VUWkcwWDBqQnNoNWJpalZibFd5ZGk0UTl2eU45NmZ5b0pscVE3a0hrU0Nm?=
 =?utf-8?B?NC92ZkVxaCtFeTJnbGU3eGwzcWVrdUNEamJ6WFAybUpoTnl4VHJsSEh4MW5N?=
 =?utf-8?B?VGJWVlBWVnlKcTNrUGxiMTB5a280V0REQlFNeXBHTHhuMW9tVTdtVFRNcFVK?=
 =?utf-8?B?OTFaTUd3ek51VDB2U2t5TWtJcXVhc0V4dG5YMFp1Ymgvc1dTVDM0bUdBLzl6?=
 =?utf-8?B?U2ZneUJKc3o2NHJsOG1URUxrTWQ1OWJTK2lUeTYvcDlpTnJIVEhTTDg0M0t6?=
 =?utf-8?B?emZBVXZ4bGt6Zk1EaDE1cmMxZ1duSldiRkpyY2VjUmpodHlBL3hDMVJaZjVi?=
 =?utf-8?B?RjBGbEtoRDF2NmRDMk1BMC9WZENhR2c4MUduTHFRWDhBWmZudmJ4YlFqS3hB?=
 =?utf-8?B?T0U2MzJFYkZBcHdSbmtJRC9QWnhvMXBSb3k3TllrZU9NOHE3VTVZSVRxWlNN?=
 =?utf-8?B?NmpQc2ZwVWExZmlSSkMxN1p3V1pOMDFMOEh5empaa2UwYk1HT0YyR1hUcGto?=
 =?utf-8?B?OFprdC85VHdNTitSK2dVclZNeEp0aWtHUzRueVl5Q0pXL2xqVWI4T280MHhK?=
 =?utf-8?B?VWE4V2x1Vjl1a254TEFEK2RvZXlwc0xmUWlEamZpSzJzQXV4TGx5TEZ0NElJ?=
 =?utf-8?B?bnZWOHlzMDVPK0h0Rm1YYVhoZFA0dEhZa1dHQTZpeHhqWVg0eE9VQVZrMjVH?=
 =?utf-8?B?YkllemdEWklOWC93RDVzWS9MSkNjWjRCdzhyTXVCRjBJUFpLY3FPU2RrRUdt?=
 =?utf-8?B?U1U3UDFtM1J1cEV3V2ZMSkQ2Z2R2b05BOWlMaktoakFubVNkVDlRQk1QUWdt?=
 =?utf-8?B?N0JrMVNaMkdweEJOT1RvUTR5UGt2TmNTRUJjYmJLVWhBQzhZOXh0ek9UYk1s?=
 =?utf-8?B?NHNKWi9MWGdzVWtLUTZGM2IvOUdQUERwV0JNRWV1TGY4b3djbkFuTSttKy8r?=
 =?utf-8?B?cUJnN3p5TnpvK1dlakJTTVJyUjNlMDk2VnFtNklHYTM4bll2VlVNVExiUFgw?=
 =?utf-8?B?dVREeU13bEtVQjh4NmFRQ0xWZDF1Z3dBNERDK1NObi9jaCt0Zi9pZlZ1dXB6?=
 =?utf-8?B?UnFxU29yODBlN2tudzZlUFJNekNadFR6VkVTYjRPa3VRRktScUFQc29HQlRk?=
 =?utf-8?B?SmJ5bTFUMXFHbXlmRSt6NVMyMkE2NmE3T2xuZ2c1cEZXcnZJRWZmbHBTbm8y?=
 =?utf-8?B?aVoxRlJyeWEzVExibk5ISkJRYUc5WXpGYmFyakd4SSs0T2dicm96dERWS3Ir?=
 =?utf-8?B?Q3hLSmQzWkZ2alh5aHVLKzVTRVBIS1cvY3BWMGdmUlIwTXN3OTNLMEpEUmlH?=
 =?utf-8?B?bHl5bjd5ZzJKZ2Y4VGQ0R2dkaGQwaTh3bTNlaUhrZHFCRkRmZ3pkdW0zMnpR?=
 =?utf-8?B?bWRBdlJydFZlL1duWlBDaDRnZGs4SWMwZEdaeVk1R2JBdUdHZ0J6RFJxcjk4?=
 =?utf-8?B?NVczM2hnemtYb1dKUUtRSUZ4WnFUOFR5M1N0ZVR2eHlSVDk2cFU3L0hCdXU4?=
 =?utf-8?B?UWFCL29waXJScWVEbFJFWStSZlhNWVUzc0JkODNRMTZUaHkwMzJISnY3enFr?=
 =?utf-8?B?dVpBL2NHUFpZaWJHVk5TaXlpOHRkcFdTbTNMWjgyUjV4S1VwSmZnVjhjYnRI?=
 =?utf-8?B?UmU2OGJFV3FoS2U4MFNLc1FzRmJscFBSL016SHAzZ3VNdlk5QXltUGZUSTc0?=
 =?utf-8?B?emlpZHFKZFB5OEkyOWVIOUVKUStDRms2R3QyTWFtNjY5Y1o0bDdRbHBCU3hi?=
 =?utf-8?Q?ZBmqHiXXAqmnOAQ5mQGCm6FCXauExJH6U9FRAsaSAu66G?=
X-MS-Exchange-AntiSpam-MessageData-1: bO0/IR76hK3fNA==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 18cd1039-f945-41da-d2b7-08df5aa26ec3
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:56:20.0968 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mvcbTJuSwjqPtp+NWm/mqkgWiocQY5xZfItUL1rp2mJrjFb+gxA7IuQtBlBt8wGxYWRVRTyxcV7BGML/obOCDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR08MB331644
Received-SPF: pass client-ip=2a01:111:f403:c200::5;
 envelope-from=den@virtuozzo.com;
 helo=DUZPR83CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/10/26 19:32, Denis V. Lunev wrote:
> This email originated from an IP that might not be authorized by the domain it was sent from.
> Do not click links or open attachments unless it is an email you expected to receive.
> On the postcopy destination, the postcopy-active and completed states
> can be reported while the VM is still in RUN_STATE_INMIGRATE. The run
> state only changes in loadvm_postcopy_handle_run_bh(), but
> loadvm_postcopy_handle_run() switches to postcopy-active before it
> schedules the BH, and the listen thread can report completed before the
> BH has run. Precopy does not have this problem: the run state changes
> before completed is reported.
>
> We hit this in production. A VM with a persistent dirty bitmap migrates
> its bitmaps in postcopy, so libvirt runs the Finish phase as soon as the
> source enters postcopy-active. Our libvirt reattaches disks on the
> destination in Finish, and the blockdev-add calls land while the
> destination is still in RUN_STATE_INMIGRATE. The new nodes are created
> inactive, the device cannot be attached to them ("Block node is
> read-only"), and the guest is lost on both hosts. A bitmap-only
> postcopy makes the window wide, because the listen thread has almost
> nothing to load.
>
> The series orders both destination states after the run state change
> and adds a qtest check that fails on master; fast snapshot load
> (postcopy-ram with mapped-ram) is not covered. The series also gives the
> source's postcopy-active the same meaning. It takes Peter's idea from
> the review of Juraj's RFC [1]: record the package-loaded ping and send
> the pong later [2]. Here the pong is sent from the run BH, after the run
> state change, rather than from loadvm_postcopy_handle_run(). Juraj
> confirmed that this fixes the unrecoverable source he reported [3]. The
> late pong keeps the source in postcopy-device longer, so it can be
> dropped without affecting the rest.
>
> The late pong has two more consequences. A bitmap-only postcopy with a
> return path deadlocks unless dirty_bitmap_load() stops holding its lock
> while it reads the stream. That fix was sent separately [4] and this
> series is based on it. The new iotest case covers that configuration;
> feel free to drop it. And an autostarting destination that dies between
> vm_start() and the pong lets the source resume after the guest has
> briefly run there. This cannot happen with -S, which libvirt uses.
>
> [1] https://lore.kernel.org/qemu-devel/20260423154525.10292-1-jmarcin@redhat.com/
> [2] https://lore.kernel.org/qemu-devel/afJg6VzsaslzZQW1@x1.local/
> [3] https://lore.kernel.org/qemu-devel/20260929132150.2215007-1-jmarcin@redhat.com/
> [4] https://lore.kernel.org/qemu-devel/20261110155113.2721134-1-den@openvz.org/
>
> Many thanks to Juraj for the postcopy-device state in 7b842fe354c. It is
> what gives the source a point to wait at, and this series only moves
> that point to where the destination has really left
> RUN_STATE_INMIGRATE.
>
> v2:
> - the run BH sets main_thread_load_event instead of a second event
>   (Peter)
> - the destination's switch to postcopy-active keeps the explicit
>   POSTCOPY_DEVICE check (Peter)
> - new iotest case for a bitmap postcopy with a return path
> - the commit message of the late pong is updated; the code is
>   unchanged, so I kept the tags
> - rebased
>
> v1: https://lore.kernel.org/qemu-devel/20261002110258.1835979-1-den@openvz.org/
>
> Based-on: <20261110155113.2721134-1-den@openvz.org>
> Signed-off-by: Denis V. Lunev <den@openvz.org>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: Fabiano Rosas <farosas@suse.de>
> Cc: Juraj Marcin <jmarcin@redhat.com>
> Cc: Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>
> Cc: Eric Blake <eblake@redhat.com>
> Cc: Kevin Wolf <kwolf@redhat.com>
> Cc: Hanna Reitz <hreitz@redhat.com>
> Cc: qemu-block@nongnu.org
>
> Denis V. Lunev (5):
>   migration/postcopy: report COMPLETED only after the run BH has run
>   migration/postcopy: set destination postcopy-active in the run BH
>   tests/qtest/migration: check the destination run state in postcopy
>     tests
>   migration/postcopy: answer the package-loaded ping from the run BH
>   iotests/migrate-bitmaps-postcopy-test: cover postcopy with a return
>     path
>
>  migration/migration.c                         |  1 +
>  migration/migration.h                         |  4 +-
>  migration/savevm.c                            | 25 +++++++++---
>  .../tests/migrate-bitmaps-postcopy-test       | 39 +++++++++++++++++++
>  .../tests/migrate-bitmaps-postcopy-test.out   |  4 +-
>  tests/qtest/migration/framework.c             |  6 ++-
>  tests/qtest/migration/migration-qmp.c         | 10 ++++-
>  tests/qtest/migration/migration-qmp.h         |  3 +-
>  tests/qtest/migration/migration-util.c        |  8 ++++
>  tests/qtest/migration/migration-util.h        |  2 +
>  10 files changed, 88 insertions(+), 14 deletions(-)
>
>
> base-commit: 723622bedb0b423de7d1c61ebbe6e7a71934949c
> prerequisite-patch-id: 67b7337e86202ef7509fc53ff8915a814a477e3b
ping

