Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55C30606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=kyKMaz5n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe7tA-00015e-7v; Thu, 17 Dec 2026 04:35:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe7t8-000156-7L; Thu, 17 Dec 2026 04:35:02 -0500
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com
 ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe7t6-0006Q5-JS; Thu, 17 Dec 2026 04:35:01 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kXFSHoVbJhc8Op0SK9kTXMzwk/oNlVwF6biM0qwWQ+DcA53ikNKvumZWG9/y3uydSIKC5mHG9Ku+HKbGjNk1ox6+PW8maqGYyu+1x9YQvRuEiZzK6SfMkInWMypOR0+5Y1C/Ig81u2w4Q9hfjYEPDmuvTbBzgzkVGdRLtWQmwaFaTZase3oO372v1TR5jA3g9MDidcjN7juOeYziIEywEOq3ItS64GI8iKq5BHd0K1tnxJyII+C6YRcJrwZcxGVXRBPyn/glOSTOLCQQpNs5O+6PEIf8bBmUR5/wmHLFjr7CUqHfdL/C2fV9yDP5Ioz3JXP/kam8sbbKWaHbZZ+XdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VBBSgBcJ1eWO9hjVxrV9vHI60d5F/K694ewlBcthfu8=;
 b=QDbNWdtbYkTxc8PCSu7+iTqAvzFnQKriQJDElVMpuCDYKFy96t9ScmkMdfnelnMTDgVlPBsbOlJU7UTwahQLi19z2ypLIw7/wotpaV9PyDlNQXivy6g7BG8sr0sCaVhWsr4Nr9Rr3YAFVdNdqFkXswiPuEhzBGHKnalCoTSi/ZQKQotrGd7xZu4w8BBtCJfWhsZz+DpmXQSw5eSpsXGgXpoPbt1o6/mf5y5JuMli+haM/4jgxGPkseuRwmiIgaZ+JWnHOFe2K76pyJGFAlFnhBzV9iUI71SaYeyoAG03QN5qL3mRklb/45h1+8mrXNcxzyDFzz0BjwSUOT/PzuS+tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VBBSgBcJ1eWO9hjVxrV9vHI60d5F/K694ewlBcthfu8=;
 b=kyKMaz5nEchUXe1tfodbnZq/DjJIwqZsjm0cOrkqamH3bIoog1Kc7LQ/K2jq+TlGBkpUUveT4QDVQBUBNHtcy+G/QHP/H9TIpeNQCXXyNwY2K6/J4Lze6wrpgI3HiOh7jiO11710KHx4Ucx3HjHxrb9SY5dwh2HxlV5rxtEAl/IbOvpezbz6gHJS4ww0fPJ1EqnlRlvWaI9XFqA21BO6r98R0etsoyeaDCszHIP0+5CeUHEPxDX7fz+9mItqBSMuM+viRY/ydAvURlywZ9mu8tsSbwoM15SndAcvP85m2tlf/+GNn36aoLz+16qJnAVbBla5BhMyvPjzBqyLCOOvsw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by GV2PR04MB11977.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 09:34:55 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 09:34:55 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: aleszlucero@gmail.com
Cc: pbonzini@redhat.com, qemu-arm@nongnu.org, qemu-devel@nongnu.org,
 radu.pascale@nxp.com, simona.toaca@nxp.com
Subject: Re: [PATCH 3/9] hw/misc: Add i.MX95 SRC implementation
Date: Thu, 17 Dec 2026 11:36:02 +0200
Message-ID: <20261217093602.2398009-1-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHDi9totLLtmBzt4vrUi4Q6zLFRPff5zyQAiew7f-Vnr_1mcaw@mail.gmail.com>
References: <CAHDi9totLLtmBzt4vrUi4Q6zLFRPff5zyQAiew7f-Vnr_1mcaw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0012.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c8::20) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|GV2PR04MB11977:EE_
X-MS-PublicTrafficType: Email
client-request-id: b02127c2-7ca0-4fd1-af9d-ce45250fb113
request-id: 2ec24573-829e-44bd-9ca2-08df5c210220
X-MS-Office365-Filtering-Correlation-Id: 2ec24573-829e-44bd-9ca2-08df5c210220
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|18002099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|22082099003|3023799007|56012099006|261009223027099003|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: lTiK0NdGHrOESghSttnWM334598lwPbErtmQGjL69e4OT+XZtNDsnGeofN2KSM7jml4LAaCfwHpfx4NUyNzb6fs0SkAdkeIah6MMRywkE8FPALUNuGoDX3G3D4bOdY11oivo0EHVziD/cj+Sdc268W3RR/xWQVU7D3W25GQkD6Yj4D9ZLsx+HUik87KQ/BU0Sbl7/Y1j8FHqxzuqGMMBh4Hf7qg5eLMq8H4MVRnUgCGUMVgunQGVqu4E4e1qjFffMSZpKN5ZnUEo3eLDTonEgLXq3FQ+ted/UcOpwdqAQkU+UPD1gj2zYyg2hUS3oqYLu9Irx4zI77wZbQTcENyxsk4Z0aFisFcEUtrzGBscRRMp+ujksZIlKh1C3replEHK4Q2dSOh/TYBbBtsvDlYdFHK6YIvk9X1NbBu/7Sn0Y2BmOGXz/8q7RIIA7bS9QJGBjkRMA8IbzllHqn0M17qhExabZVrSk7bpzXvz1i3jsedcGW6ZfDOfrN0XJmAZgSGils+/kIp7gJp0qIFITqOXc9Bwxl3bhpbSpqafSxWnJGvBOd9ZG0aTYjD0QaNn/ltFZBZn2f4DWuCpBtMxWtRvM4rwFBz4lv18iyiSNoAuAvdZL7x2RmZXLr375ND5i1prs9c2Be+xNvyMgcWbO0pnrb2C0Q8liYOcqqsiYZ32p+0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(22082099003)(3023799007)(56012099006)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Hw7JbaXbvQi+c0prbdz9XffK1qdjMy4tw8z/+a75NRKRCR/fYhhgI9DPaHku?=
 =?us-ascii?Q?LIXwLpXVIH7Pd8eVDKE9jeKwW4T12o9nqjyiOHPf9+Zk9KifZv1dalL4tiMK?=
 =?us-ascii?Q?0yVpLVUlAsPtzumUuf6E2Fxp9fGjmoAxmYetODuZikf8nLmYtSZ8eKUQZcpG?=
 =?us-ascii?Q?i6Ck3AqEUDHQht3PPbQZBVpoLFZ5O0ybVfuT0c99F9i2+dlPsu3uG4CLKMUD?=
 =?us-ascii?Q?8PefoF6EZEyDmBgemniocUtRClPO8LEh0A+PROZi0HeADQ0DXzJE31tJxpau?=
 =?us-ascii?Q?3Ocqez8WEMj22gTFtc4VdgLzef+8QNrsfN8ZTSa238kY3YK9DxI3a16rYiWA?=
 =?us-ascii?Q?RwhUWoCQ3ykQvrEV0Z8lSf8OZL0DxWS/ICvqjBLv9HcOzSEZ3a1LsoLIdeu3?=
 =?us-ascii?Q?KKUcRgmXHJx9RmjNqya5cjf2iE9ye9G4DSNd3XMwn22MyRCi3DQ+84m1H3Qe?=
 =?us-ascii?Q?TuofPEhH7PiSW47TVYjgy0SRYcS8PIPSvYOh6uVxi28NaNF7WawmxSS4rr9R?=
 =?us-ascii?Q?aqB57o0NlHDwW5oTlVbGRco59wjUmCoWRZYEny35Y7aEuUVZxjPg3UwRxjH5?=
 =?us-ascii?Q?TVErCsVbSUo539LFzqZzu7GToW7pVfww5tc8ZwN7dHfpqmGdmwavlUybZzsN?=
 =?us-ascii?Q?5lrEnV7icup6agbWkdM2QVTjUTyo8nTP1t11MPCrjl+3R7gHHE79XUfT7uqw?=
 =?us-ascii?Q?3tnB73zgIckIW4pInTnU1HrAS29u6RESCqG9f1sFzf1hGPFWakE5wxriLG4E?=
 =?us-ascii?Q?+iGjze/svMa9gGkD/e6p4dQDveCv+UZXbUesCiQdwn7pN1WRAZ5L/8Kd+Fcm?=
 =?us-ascii?Q?TV629ZNJDO+XjBlNSpcE7ef+Mn+OFURP3lfxkx7mcfcOAfjljm5jzCrRbpdf?=
 =?us-ascii?Q?xQ8KMhxpjpapW9lujRdLUxYBfXpYATDn66QL+1kHXMZuI42DEgPmsL4hq0ZE?=
 =?us-ascii?Q?XZmYXIa1ZBbFB3b1BYcGOFgg5TN1Mp+GbIkxgzltVQaNyn+LA3tRjl40uLsX?=
 =?us-ascii?Q?D3QFE4X+Zhtfm0ROp7Y2MyPPAmRzhiWWYhPjDl47qoilTwblSkpelCUsrxY7?=
 =?us-ascii?Q?lPyYF7wpBDiy67Sz6/S4fiz2Isp2naT7FaEH4khUyVyKiVGjqEd7DHLDTBv3?=
 =?us-ascii?Q?Lz5vGhtvxr9JldmmnB3D8pI9mMrZ4Ft34r/novAnJhQbQT8ryoC2CQfrd5Hd?=
 =?us-ascii?Q?ierHm5hnZD7LtWQUeA3oNyqEfeYbMYxMDGvjJoRbmiJrChcGDpXTPa198pCE?=
 =?us-ascii?Q?5DgRpnkoXluXyMkTeL0zhWCsDDT8LKUxWM6UgIRQ9fqukoon/yQe3NGaYYft?=
 =?us-ascii?Q?UQgAvT7bFZ7qPgjAquEqtgEVWba/Oxfs0YrKVbBDMgFGQvXyreuK2dxsp71H?=
 =?us-ascii?Q?etYoIcG9GUSBtivKjzeC7xlL5E+0EYTyAfO9Yc6Lrf31YPnzeFF5C/rf+yX9?=
 =?us-ascii?Q?0QVXzZvP6K0faIG0dnmhnDqpHTN8vjIzxHMyj7fgyLnS3L+dtxFBgBzH/Vol?=
 =?us-ascii?Q?DEAUv/Ahtw1HDYvjWZVXFYlZHAgiNgjPue1CzrYzKqq2Bx8lNPCFnLIfqRIS?=
 =?us-ascii?Q?Mq4irk9wE7oFnOm36iHx7UHedwHYvgnRGXCdjfIcv4SePQe4vcxi94l12/KK?=
 =?us-ascii?Q?9QUes393B7xgooREFXmHGVmIuGuluf0djaRP2SbixEo9RtMzl0bvzNaCjUsJ?=
 =?us-ascii?Q?cIxGQNovtI0qzR7FvtDEOKkZ/ytXkcLyp2+DMtiA6v7wV58oFtcREfaQlKDI?=
 =?us-ascii?Q?Oi8Bsh2mpA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ec24573-829e-44bd-9ca2-08df5c210220
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:34:55.0089 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9BDWCS5JsKBMvWWlZVv9/6kWtaXwYIPaPnHYWSSn+M8X7OafLnF+r5NxuLVBeC1wf8Wfm/EaMs6P4a3MxsQyWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11977
Received-SPF: permerror client-ip=2a01:111:f403:c20f::7;
 envelope-from=radu.pascale@nxp.com;
 helo=OSPPR02CU001.outbound.protection.outlook.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_SPF_HELO=1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 T_SPF_PERMERROR=0.01 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 04:23:16 -0600, Alejandro Lucero wrote:

> Running test-hmp (/aarch64/hmp/imx95-evk) with LeakSanitizer enabled
> fails with a 106-byte direct leak in print_type_str()
> (qapi/string-output-visitor.c):

> Direct leak of 106 byte(s) in 5 object(s) allocated from:
> #0 in malloc
> ...
> #5 in print_type_str ../qapi/string-output-visitor.c:282
> #6 in visit_type_str ../qapi/qapi-visit-core.c:349
> #7 in get_link ../hw/core/qdev-properties.c:1108
> #8 in get_prop_array ../hw/core/qdev-properties.c:835

> this happens when info qtree prints the 6-element
> DEFINE_PROP_LINK_ARRAY("a55-platform", ...) property, hitting an
> existing leak in StringOutputVisitor when visiting lists of strings.
> Since ASan/LSan CI jobs run test-hmp, merging this before
> StringOutputVisitor is fixed will break CI.

I'll list the next series as depending on this, thanks.

Best regards,
Radu

