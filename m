Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6587F606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=cgSdK6Me
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe7l3-00042C-K1; Thu, 17 Dec 2026 04:26:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe7kz-00041L-Lb; Thu, 17 Dec 2026 04:26:38 -0500
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com
 ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xe7ky-00089l-4q; Thu, 17 Dec 2026 04:26:37 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dcvuSod/ly1csHdSe+Lsxrnl+W+hMbL2agHpBPBAJTqKR8/RpP+IQVPRvZ+WMAO7RRCx896M/DGohSlgVyleQH+jUgFngMeNfQoxFK2tjlouOfwlOtlhNuC1iJrLlWXQFmKPRedJJ4YsLWDv6Wl8DGtQP/JDz7Dv5pxVWm/z1cEVX90a7pU3Aj6oGnFC67El1muTRmz8kR+SWfB39sp4KueFVW0kEd05Kk/2CpMplGbPSNOiFZTeogNg6zw09Gvi0t/T9lzNXO7AdSo0Y1Ka2u4oQBAH0OKIHqcoCM9hYTtcAwhm3XzqKnr4DZpIBWImjnqNQn9PXHPxI+n8qab+GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j5P2ViSxYLkitmjNj+/3tfCG1LtkOcH8t+w7ZdawPTM=;
 b=t0os7crIl93l8TwWfkvsfif/KwrIie+rhOrArJ8IX5FLN777HNitXs6s+ITDeutp/2xn+vzzgH/prF3rw8/aaUE84zKwND4ttkdz7uHl1P+JSvRctSL3l9D7lfiZHWCS1t/lTy6pK2H9rWoEbKYGOAblaFXEqvfz7mbyNzXQgFE9Cts/WrPlAJKdAtf8UeHowctCdvERgFtlpYKemoOlRulNYAnPqOQgMVULQmhuvUGITJCHmPYy9+qsEXITvSi1NiQ8hfSerBIMZly5MWKVTwXyuRfejG0VAGShlI2ZlZjGYznL07taOVU4MmCvbwrwO9AEnYLiWJWOXkkNsQvKmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j5P2ViSxYLkitmjNj+/3tfCG1LtkOcH8t+w7ZdawPTM=;
 b=cgSdK6MeLqGZ/19H30UbQWJ59ImRensDVquMZIqKE8aeAGHKswDeNxEethUTEr0srg88pelyCBYLXADp9+GZ/DpGd8YwWv8o6+ROwjPBC+yEo9OkhaZlqKI2Zb4/gdTmMkgbPTth1Jiqh9eDNES9lhPdz1hrs8KMU45h4RC6ffsfNnbJAfgJG0bzjmiKmrVVCwencSdSteJGGmEpiwo/vi+K5tsAv8rYbVK168pCMMSUKe+JDH5ibABG/tLIkCGqdNYRVBbCzQEes8H3aSvx8B16jZtjZGGAFKs+k1ekolwlza3tv6/Y5rPbkyWtWBgQM4KhNKIifrZSHi8nMAjdnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by AS8PR04MB8165.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 09:26:32 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 09:26:32 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: shentey@gmail.com
Cc: bmeng.cn@gmail.com, philmd@oss.qualcomm.com, qemu-block@nongnu.org,
 qemu-devel@nongnu.org, radu.pascale@nxp.com, simona.toaca@nxp.com
Subject: Re: [PATCH 8/9] hw/sd/sdhci: Remove FSL uSDHC from page align case
Date: Thu, 17 Dec 2026 11:27:39 +0200
Message-ID: <20261217092739.2397213-1-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <01EA8756-D97E-4D85-8F4D-9C86B362F6A6@gmail.com>
References: <01EA8756-D97E-4D85-8F4D-9C86B362F6A6@gmail.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0050.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::13) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|AS8PR04MB8165:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6de1b614-7c49-417f-8c4c-4902ec06049c
request-id: f7ae8663-58dd-4f4e-f4f8-08df5c1fd6a2
X-MS-Office365-Filtering-Correlation-Id: f7ae8663-58dd-4f4e-f4f8-08df5c1fd6a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|19092799006|18002099003|22082099003|10067099003|261102123227099003|261022075727099003|261021121427099003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info: vUFjlrWM0Xp4LXeCL/ULvIph1jVnuKR0MLDRVIqY8UCe6sl8SiQF7ZoGOATzZkIDCY1UaQC/RL+q8sIX/wNXT+EF7d3OCQsGY7DnK/6WdnpksPfcCn85HXnx1cHTqKZBHVr/jkobLYToaoVbZvEyhbWwWHktmO8QVC4U5jefqOAMvNkOudvkDbJGO3c4Mcg4FuE1hC5o5AVIVIAMLV63H234jbUMtt+8OsMNAGNx1p2Tfjc4WX3SybaJ0l3saTfuKPw3y5uZUFZVvVpcK/H+vD4KD/f88qd9ekzfDw7I9zQesD64uQoq0e3WQBmyPsFf9OouryoBCRT4yZuW8RiZDKHySkpYHbQrKHDGVzbnnuJME3cOVhUdnXhasKV5z+vIX3PCJ8XDMSZivptXO9QchLtvfk2BepOxXSOwwH1XacL57SSJAuNp5/KS5bIpC62fxm1F27Q0BO9OTZ0zI9mSJZ09qaXKX4CPXn67xvZMw7cPdJneEHDN09NErZ6G/Vo79lxI3E1CvbC3I21zVdA0vEmoE4J5LIIjVns1JtVqGOWECOdIp419XdUKq1WMaRwvpycZR2bJsBwCfKPiPE59nooI6WI7V034aw5fazaf2FwjhMzb3yHYbIbchgx7Gl8r
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022075727099003)(261021121427099003)(11063799006)(56012099006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ezc6E7jEg1/fycwaovUIb0rQuhZEryiABYDmzHUFvELwuXzcvgS/vKTJGqPm?=
 =?us-ascii?Q?Ri2Crd9eMqC19WkQMq9InjqSJ+Km64ABF0ZBhR1/dbkHZ7hAgCFkosDBI0BP?=
 =?us-ascii?Q?Zuy5OmSUQ5X4dJWLKtde+bqWOhV81E/3wOrwWUu4qWSb3Uo3r6Kd9+u9iOX+?=
 =?us-ascii?Q?/os4CZJJGBu3uq57vxx/azcqLDEF80QOp7fElwBqZNlNgIewV5B4NnKe1SOr?=
 =?us-ascii?Q?YEYpEUJLNiCqpGUV2EuxIKweLKykjaonheJN8f0Do2RdBl1HxDyBJSAegdW7?=
 =?us-ascii?Q?xOHDb0/m4ym9atlopm2qpZAp4LVnZe6krZQt17mlakGvOmbDXyqSVoBmsvWi?=
 =?us-ascii?Q?MDWNc1vtyMazkvOK1329HstZkfv1xqUT265LIdzjuHjf0Q7abijgVZbnowsb?=
 =?us-ascii?Q?U3rzILYUi0QkjHo+ODPjeeXBr5fcMRjYuDhfVYtOV5OlFrXYx26OZ62PkFMD?=
 =?us-ascii?Q?xmOTk8wpVdn8w5d7munjHYCDQYfzx8Yrmxtj3u/yrwLNjt3PuVoLvKPVpomY?=
 =?us-ascii?Q?FfVnTx+RwyakNJMlgD4yiIteRWGyzT+cnDczrx4p0O9ttV7zLv6e4xVE8xPL?=
 =?us-ascii?Q?vrGxTzD5HjGcvcOvPPsCwdADLdcK/f/XJIf2DUu4wcnLO9kC/GYFb8yJCm6Z?=
 =?us-ascii?Q?12CHWwH5m02pADGGAvjO8i3rMng8YOtEsNwvmZJdWnnUCikD+jvi9WuqMGBn?=
 =?us-ascii?Q?fxrg82ddlKIdrriXz2Kr7UMMW7o+D1cDguBXsoKySDhRx+LG9Kjvgu/YkFI/?=
 =?us-ascii?Q?nU0Eqqoa5T84f0AbpEdG5Nra74MwAkOkiGO4FOpAEHw9NOYB6yypAJwGnAQm?=
 =?us-ascii?Q?WCZuueCWr0aXSO40zuzGE+uVmwespi5fx6gmYGcwOvT6Mh8cBxmzW8y5nWmZ?=
 =?us-ascii?Q?NrWCZ+2sbPB328n7Nj468kOLsDh+JTKolujKWZ+eTgRxDY5Sfv+vV2EzbXHZ?=
 =?us-ascii?Q?3718PVuvWSxG3WcApGtcPwsyNsQYrG58d12Sw62Nicmq+/2Z/5zoRSeU6JAy?=
 =?us-ascii?Q?7y2NTpvisvhMaxO4kipXY2CRUw6RgPruUPFwrj416Md1eEx0aO1iYh7oOwi/?=
 =?us-ascii?Q?jGgkBJshrkZCA1jxI8HzLRLV20cXqABz/LgQ6/uGhnH6ECy7qJoXL59U3AVB?=
 =?us-ascii?Q?li5hHGzWMykBaERmNAc85skkn+BOuGMaQ4JMSIjQHvKbvJMkpLFZsIf9p5Ih?=
 =?us-ascii?Q?6x36Jb/ugbHXNCWVRrjnkVlfojsM2MA8LpujkyODTSEy2qHk/i6FYLmjAFiV?=
 =?us-ascii?Q?do0Y17X+zV5grDmvLa+SkTByM//FRY+9/6G3a/kVqxWqe4efUauxCCJ1gFsW?=
 =?us-ascii?Q?C+F1uud57Fl8v/RAjPfefUiafTPh6VnpGXTVXwjsKhqXfQ9geub9kMGsxr1H?=
 =?us-ascii?Q?UkA8V2kLnaAjQbURCaLl5GhkTYMfBlPlove9bJw5F8RFy9QCJ3JhO5hYooKr?=
 =?us-ascii?Q?IBl7dttKoRJnCIvk8lfjHseyYcjVCZO8CYK3VK/eUKqm9/F65Bc0uL0i3FyO?=
 =?us-ascii?Q?lXOe96fGIEz+TIM/1DBKqtAf3sd0bcC3VoEYvRt5/KbxxPyWI62ONlT9hNXr?=
 =?us-ascii?Q?f43sSDpc3VZ1JnUlbMcHReDXPDtVsORV+0T25BFxdlHz+v6zjifl63pNDWPw?=
 =?us-ascii?Q?UVc5HsJdh/lBMdLAprHWDY8WvANUOMj+cxsTVwntl8XkDSzS2sykBgE405MF?=
 =?us-ascii?Q?y1wvp6EjuNpy1NB4GJ4WpLl6Hh+rlWx/zIqCoVrGhg9LHuZ6cwasW7nOcfAV?=
 =?us-ascii?Q?u+K3XVzAqQ=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f7ae8663-58dd-4f4e-f4f8-08df5c1fd6a2
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 09:26:32.5565 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7p/+hrpCmpRnp6Wwefr3O7QiGznAybnpC3sUReCh5LZ+XKm/5VIhScfdBDj5xphdpE0owifBQ+2DDCFcpUXrTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8165
Received-SPF: permerror client-ip=2a01:111:f403:c201::1;
 envelope-from=radu.pascale@nxp.com;
 helo=AM0PR83CU005.outbound.protection.outlook.com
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

On Sat, 12 Dec 2026 15:31:06 +0000, Bernhard Beschow wrote:
> There is already a reviewed patch fixing the same problem on the list: <https://lore.kernel.org/qemu-devel/20261104165927.678833-9-bin.meng@processmission.com/>

I'll drop this patch from the next series and mention this as a dependency.

Best regards,
Radu

