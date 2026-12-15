Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB26606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=HoRpNtTf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdRCt-0001DL-Fj; Tue, 15 Dec 2026 07:00:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>) id 1xdRCo-0001Cc-5T
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:00:30 -0500
Received: from mail-francecentralazon11023122.outbound.protection.outlook.com
 ([40.107.162.122] helo=PA4PR04CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@virtuozzo.com>) id 1xdRCl-0001wb-V1
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 07:00:29 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W/LlZcXwXS6b9y8lBLcr3PoZfdlAe2t9+PguUn/8ugU52Qg9hfaf7R0JUoRTbvMLN2/lnbLo85UvkuBMzsIk7/1f6vVzgFYAEEmxHGGbwBUOVw61NvgnFr8yeD+hVnQt43lbgZIq/aTAsUkJ2soaQDJPZPKk/5z2IERMZSDUYnuPgVjIqwP19WsG6d6EmePIy/oWVBDEdXKXVa6scYkqPgmBpZ+tuHRQJh6V93xXxu6+gT5Gd93voEMsmCFSvvy/pjsV+bqBckp9eMRKiMpNu4NLQA/djlIj7zpf2GTJLshpqYWb6VjzZugOmh+xpRQx7tBjX+q28/FIEQOlAVjfMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BFVF4bG6nGclac0h5BAnmleDN5u5XxSasr/GG6cZLCA=;
 b=Pr/ZCFmFMH6bLjIQeBo8vvNTuM6QgoLxB6GdfdpKObm4ftsk7wk44+8bxw5jT1b7ncoYnsSfTF+ie7nGk+wMgXcC5/E2zQxs1I5IC+OBYam+FwYKcBy+M995/xGvH1jlvkiwXty50hBEsCFceePi6Kc9QIMU3FnQzgyQZmc0Yqh3wfzO8kKMgHdSi60qYk2SsLEN0v9ZNopEWAjxwzLA190gkbuSd4XhLx1IY4IUHBPPH22UB33xSN3sUetVaDzBQpRVJCXVU/n3MvOgSUrhRtDVjoPKxaVs6fS9cLL1VVk0tkoNOt62DIIOykliqqwxDy9aKY3GpqD/UksjURoOAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BFVF4bG6nGclac0h5BAnmleDN5u5XxSasr/GG6cZLCA=;
 b=HoRpNtTfWDcwINQO58DtQvLGNPc0ncXrzrm/5XueCAsvc1EEEjJi79Odf9d4O+2t4e/qBiQ/vRi5ggwvMFYzjywwYOPcYjZo5DfnqOU7uGX44TTDPQzLD/GsOLy+SxKH1R7ACLqH0Sjx/WWdZ+3fv4EXdW+e6OCP4+hnnlAfD2Q/6os5vssafXj0BeltPyg6gt/oy0V9MlPZ9cqAlBZ0ADsyZoV1Hyuluo/2owXf+25+pdbX6H0maStlbESPASu0hipRiRuT/NX1SVYHZHY7th32Fi/rMY2T0cE5o8+yTn6dJ5rNoX+8wMX2/hyJuBWKrd8ls2irublXoidffv8Flw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com (2603:10a6:20b:2dd::16)
 by PA4PR08MB6175.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 11:55:21 +0000
Received: from AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd]) by AM9PR08MB5892.eurprd08.prod.outlook.com
 ([fe80::94bb:633f:1f55:4bbd%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 11:55:21 +0000
Message-ID: <c2e52c4b-86e9-4abc-8d60-b6f172ff6a01@virtuozzo.com>
Date: Tue, 15 Dec 2026 12:55:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/1] virtio-scsi: fix hot-plug event racing device realize
To: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>,
 "Michael S. Tsirkin" <mst@redhat.com>
References: <20261023162000.2796947-1-den@openvz.org>
Content-Language: en-US
From: "Denis V. Lunev" <den@virtuozzo.com>
In-Reply-To: <20261023162000.2796947-1-den@openvz.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR03CA0071.eurprd03.prod.outlook.com
 (2603:10a6:803:50::42) To AM9PR08MB5892.eurprd08.prod.outlook.com
 (2603:10a6:20b:2dd::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB5892:EE_|PA4PR08MB6175:EE_
X-MS-PublicTrafficType: Email
client-request-id: 39441c43-eb0d-4a32-a36a-ae29bfbc1aad
request-id: e4cb9d17-422d-4659-4466-08df5aa24b94
X-MS-Office365-Filtering-Correlation-Id: e4cb9d17-422d-4659-4466-08df5aa24b94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|23010399003|1800799024|366016|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261026121527099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: /XAMpbSZlYOevU0Orr/uBmgTFwkgmJJo+GntPZdlHEBKXraxFMMgE16fpHMJjWZpC9n7wpdEb9aW4SkI1yE3kYUh/x8uV5yC4kDvlqfnu7/AJCCnLUbmU9ijWxE/LUMQGj2OU2dzZuX5A0WmoQd5XMEch+87OyD6JKE2oCX9L7p77SLvw2klbAb5jczpgQK4appLvdMgRo8y6fqddlSXeJk71ak2UN78aDvW/cwJFpZ49VZFFYnk1xf3Wo+VduvpAS/XrCnHkdztvm7MDl3fB+jMFVIbblEUNTMVrPcvdWsGSBh1XuHGIipM5ZpecbvvFpvDHpa8AxM9/ceBAKCI3lQxnc0hHumVhZyttuFOQM6ON1EFqzutNleWyQYHwsz3dgQnY6Q1HsfAvkF9EFW/z1hI8R1o3V9z6BEFqmrCluaHR86ZWr2n3YkXccFPqlea29eVa4iQd5v5Mb90kplDU6cOfmqMDVmk46dDzJQ1sxK1oLAMQg5NNtDftRC+wadlkMApTo5Knix0nzy1OTaxMxheceIzVgEzcet31WoHU8sjZNxH6tLDDuP54fmjf96okkK/yDxv17f9liUItOP03CWDEL4BSCdgwAaWRbn0YdWBjiPlzcnJgRbVh8JNbUifP37++frjUCtVnpkmk13ASt8o+u1vzsMLV1L+GWQUcqc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026121527099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RmRCOEZpVjl2MENsQWJhSU9tY2QxanZTbWY1R0ZkNVNLd3NnKzIwN2l1eXU5?=
 =?utf-8?B?eisybExQR2tHODBNQkZGYVdmdXJGS0hyeUg3ZE9pL0paTURBbjgvTVpTa0hw?=
 =?utf-8?B?WDRxSjVzekZCLzA4S2ZCdEZobXFseTUxMHEwVjZCeGU5TzFyVFNCZWZ3UUto?=
 =?utf-8?B?Tm53bERjcVNHRnM3U0dUb1JLVGpQZDE4UVBodU1uTlNMRWdrSTZyMC9ER3Uz?=
 =?utf-8?B?TDRCRDJENU1UNFZyTkVOK1pPWUpZcSs3Q2FRK3RQd2s5ckVvaERjR08yeVVn?=
 =?utf-8?B?RmUzTzNBUU0wRStDaFpERm9KYVFNd1RKanhDN3ZqTnY0dHpQclhzalBOanM4?=
 =?utf-8?B?VENmRGdjY1FXOXdYYzgvblg3Ym9oZHZPV3N4dFFuVXRjZU1mem1JdmJPb1hj?=
 =?utf-8?B?bzk4bGJDaVI4N0g2YjRtRXlRbndSZHhUclBTRmE1clFxWkpGekhOdzlJYW1L?=
 =?utf-8?B?eC9mWXFjeFkwZ0dTZjJqOE9OQmR4N2U5aEtHczFJR2w1ZU9YT1NaMi9tTVZq?=
 =?utf-8?B?d3ovbTV3ZVV2SzFZM1lwN3h2bitSOThzMUtOQUhFdU4xSEwwYS8zWVBibG5q?=
 =?utf-8?B?dDIxUzdSU2NWejRldU0rRWxaL2NoQmFmY0NvK2M3c0NuNGpjeEZVOVVhTWlw?=
 =?utf-8?B?NUtrZEpOY1dQQmVwbWlYUm8wTHI5SlhCM2RXS3R4ZE5RK1hXQUhDdTUzWTEy?=
 =?utf-8?B?b255NUo1bEpPRGNHdG5qZE1YSnhCWlcrTTg1Z1ZTVFYrY0g5Wm5PWEZjZkVC?=
 =?utf-8?B?ZlhSOGdwNHFnNysxQzVCZlV6aGoySVRpZURBZ01zcHRxT2JmM280aXZhajVk?=
 =?utf-8?B?WEJSMTBWV0o0Q0JibDhjMlZpNHNYaTRoaVFqQmZsaWd0UjJ4TGo1clBLa3d6?=
 =?utf-8?B?RjNPVU1GK2FNcDAzQ3hXNFNVVlQ5UldQUFVjMEw2QUJDRnYwQ1NvcGpxb1Ny?=
 =?utf-8?B?VTJnZFYySDBkQmhGcTEzRFBUeHpVK3F4eG5SS3ZPU2JBRXhtVm9VOG16TWJF?=
 =?utf-8?B?Rmt4V3J0SG81ekJUY0tpVHk0MEdUZFZTOTliUVZBZDVmUUREam9TTXRvaVp5?=
 =?utf-8?B?L1IrYU9kbmJ5US9QRy9CNkxPMy9kVFpIMzlRRTFYNVUwVktvdll6QkdyL2tj?=
 =?utf-8?B?SGluZS81NWpycXlvU01ZODM0YlNwR1Z2WWRHdk0xRWNLUENUYmk4RXNRNEVv?=
 =?utf-8?B?aUppWklFemRvendndEFtUnpjM1Q3TzBVZEZKdldxclZnejBPdm9xNUR6a2Jn?=
 =?utf-8?B?N2VoOTJrQ1ptVUpacmIvU0RhUHVJZXZrbXozdTB1T2xwTm45aENRTmtkSHMv?=
 =?utf-8?B?NUg1dWVSdjJZdnVsaE11Nkt0VmdOOTd4ZG11L0R0TXBrcmRJTmdtTk1rbkMw?=
 =?utf-8?B?Q0pvN0RZOURxeU8yRm00ekZqaUNLWjRPWlNkZU01bXl0dmZqWktkUXBSUGY2?=
 =?utf-8?B?NkIyRVpLNHNScjdVTERXN3VSbkk2N3UwSTZ2aVMvTEd6U0N5T2JXZTJWR1Bj?=
 =?utf-8?B?WnByeGZqd1Y2Ti8rZEt5L0RySXJ2SDVSYm4wVlZtQjNLOGliWERSM1RIQ0RH?=
 =?utf-8?B?cUF5TjdsTzZ0Rm5XV284ZmhHSnZKdnBId2NTOTdxMTRCOStXTS9OSy8xbUVW?=
 =?utf-8?B?ZEFqVENIaDRCZ1hzL3BXVU9nTzdCNFZTby8vN0N5UkVOakUxZjVIcHNFMjQv?=
 =?utf-8?B?cFVOaWp5MW41ZE1vQmJ5cWZhNU1VQVRmYWJKSFR1bTY5S3VZckxPQll0MHRZ?=
 =?utf-8?B?ZEZOZ3BMZHgwcE9mK21xSklEU0hzbWs2VVZ1eTdYWThrS3MzLys5eGFZM3VO?=
 =?utf-8?B?cUpmN3ZNMEJ0dGVrcitMeStzdk9tbWVZeGF2WWswdVB3d0ZuaWQzK0RmUzhx?=
 =?utf-8?B?UHA3aEFCam05bTdVQ0VSR1lYM3gyNzB2bHg0azc2bHZINHM4dUJaZmk1L05H?=
 =?utf-8?B?dFk4Wk0rU3M2a01VMVJEcmhJY1RTNzNxdmYxTXFGZjA0d3AyanpSWXE0VHYx?=
 =?utf-8?B?Z2tiMXBUQlBtNW11RTB5VHVBM2JadWZPelRnTmdISnh3T0ZkbjJrTytONGl1?=
 =?utf-8?B?YXJ1WGtTSGNlVUtoRjNtaHVhTzhhZkZ4L1NoVFdvdnM1Zk1TRWdkYUo4WGJl?=
 =?utf-8?B?S0EvMjBieEJPTUFjd3RwajRMcTJkQWRnQTEvSVFFSEQrWXR3cTNCUEZyOTFX?=
 =?utf-8?B?Q0E4QzJpQWJvT2Qrb0gvU294QkI3aW9rVFJReVlMVXNyTG9mWVp4Y3pOVmN4?=
 =?utf-8?B?azlWODNkMUJoQTlZSFNUVWE5cnB3ZWpVSW83ZGhGeWNsRENVcXRIVU00cjNy?=
 =?utf-8?B?M2VyaGMvMUdQVTlFd3ZTZmt6dmRLL0xDTjdRNVZBSEhCU2ZPd0J4bStUQXk5?=
 =?utf-8?Q?zxk6eSeK2u4VXMXtXX2IHV+k3KmMExvTNnmkTOa/mo8oZ?=
X-MS-Exchange-AntiSpam-MessageData-1: YnLpPJwB6BYYdA==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e4cb9d17-422d-4659-4466-08df5aa24b94
X-MS-Exchange-CrossTenant-AuthSource: AM9PR08MB5892.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:55:21.0517 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mi6hmUn0AFMD7HOtgxitz10ha6v4ar5zm4vzHRzdt5ZZyBaS5BMnzrX2xaLoO9k93AnATVUr6oyO8ZlE797/Fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR08MB6175
Received-SPF: pass client-ip=40.107.162.122; envelope-from=den@virtuozzo.com;
 helo=PA4PR04CU001.outbound.protection.outlook.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_PASS=-0.001,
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

On 10/23/26 18:19, Denis V. Lunev wrote:
> This email originated from an IP that might not be authorized by the domain it was sent from.
> Do not click links or open attachments unless it is an email you expected to receive.
> A disk or CD-ROM hot-plugged into virtio-scsi sometimes never shows up
> in the guest. QEMU has the device, the guest has consumed the RESCAN
> event, and a manual bus rescan finds the LUN at once. We see this in CI
> with Windows Server guests (vioscsi) and with Linux guests, always with
> the controller on an iothread.
>
> The event is pushed from the plug() callback, before the device is
> realized, and the iothread request path does not see unrealized devices
> since 8ddf958e8d62. A guest that scans right away gets BAD_TARGET and
> does not retry. The patch moves the event to a main-loop bottom half.
> The alternative, letting the request path see a plugged but unrealized
> device, would undo what 8ddf958e8d62 protects against.
>
> There is no test in the patch. The window lies inside a single
> device_add under the BQL, and a qtest or iotests client is served by the
> same main loop, so it cannot send a request in between. To reproduce, I
> booted a Linux guest with virtio-scsi on an iothread, ran QEMU under gdb
> in non-stop mode and stalled the main thread for 3 s in
> scsi_bus_set_ua(), right after the event is pushed, then hot-plugged a
> scsi-cd:
>
>   break scsi_bus_set_ua
>   commands
>     call (int)usleep(3000000)
>     continue
>   end
>
> Without the patch the guest never enumerated the LUN (3 of 3 runs).
> With the patch the same stall falls after realize and the LUN appeared
> every time (3 of 3). Without the stall both builds pass, which is why
> this only shows up on loaded hosts. tests/qtest virtio-scsi passes.
>
> Every release since 5.2 has the bug, hence qemu-stable.
>
> Signed-off-by: Denis V. Lunev <den@openvz.org>
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Fam Zheng <fam@euphon.net>
> Cc: "Michael S. Tsirkin" <mst@redhat.com>
>
> Denis V. Lunev (1):
>   virtio-scsi: fix hot-plug event racing device realize
>
>  hw/scsi/virtio-scsi.c | 38 +++++++++++++++++++++++++++-----------
>  1 file changed, 27 insertions(+), 11 deletions(-)
>
>
> base-commit: b6c4b7e86dec12d07f5cac65265b986d38ee9002
ping

