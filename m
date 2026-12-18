Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67544606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=a7RRQAAq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeSTB-0003d5-5F; Fri, 18 Dec 2026 02:33:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xeST3-0003cE-Gl
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:33:29 -0500
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com
 ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radu.pascale@nxp.com>)
 id 1xeST1-00050d-Ry
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:33:29 -0500
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nJFHZOl5toRAfZFRo4xPDXtfAj1CbF5iykQC4gfv0EgGJ2YUF2LwrWgdtrDkehA2YiIe5jS2C08OG6qXEMHV/ExGaovHvQs2EefiOFm+nuxVnnAqj7Epd+mmJWRMejrluRQsjFz4WhCVobz+iGbxPhnMFZpz8XDTIKbRco7lgAkXLD+j8eg8JvPh8p9t4T39diw5nCtqKFRjrrGavupqZKouf8CtfvD/3EVNMSbRYXWX/kErwtrkyZOQegWdjNZJbrFTkqimgilxJz5UQPRj278t5JMh/0oGVo0UzGnLVbhitTacWsOJKLCLaxbkhEPoQy+zM8mq1+aQzymYUFWCyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qTXm99b6aSDr+XpnDtj5b9xfrZBUVErkuKnWxZt5Wt8=;
 b=plBFWTfjwQOC+jNtg3NOsGh5+NLtRR78igm3uyfN4eL+yr7iLsKUBHNnn5xBGj7C2j6eH/1t7hwm7DOM1bsa9YCWBLOLqxiQAwMjKxIRArQsprkLYkGDVaVbPu3321e5k8YQQ7PRejw9O7G/nraNJw6N2QyWcpuOrKOCuVHtDvnvzGtkPLiJkiTdN/6imRmaACrcVj/l0xCwKyYlmxop+t88yWdDb/X5Ufgd2XMzw8X3XDwBl2owNXm973/xn7GAOMx0XhVLm+3La6HUH4I/nlxj1kSwrT/CE9droK5sgTbi3zeWXGz6lLwVIfo4ubnWEt7sVLKq57pDec2a3wKV5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qTXm99b6aSDr+XpnDtj5b9xfrZBUVErkuKnWxZt5Wt8=;
 b=a7RRQAAqzriRWcqWbak7269kD8Aeln8iJgYHuvrGS3UzPcQZ58a7vNjrV+1zN+6yT9TbK9OFjzVzfCi8N1cXZ81akOZBpUxSOhDIxRZnYKlX8YVIZ4JdmxgBc7XkZvwASAW0koc47QrtXpODcB88Koc4DRPS6FfVhYgGbe1+AKB/2s9b1cd9XU6zyx9LKutwtmKXJk3EijVppouw1pRUZKENTyD4oJo1sAHpdw7nK1BnAupzfIyRBjPG0r3qAgQ+h66njJUy9kJJKzwIyXo8stfH4cY0Ojtpg7eb6FRsneiundtZbHruzOCVbLA6LLnRTIHk5nT84XRg4jSKzw5k5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com (2603:10a6:20b:34c::12)
 by PA4PR04MB9640.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 07:33:24 +0000
Received: from AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35]) by AS8PR04MB8484.eurprd04.prod.outlook.com
 ([fe80::1ee2:acde:3104:5a35%4]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 07:33:24 +0000
From: Radu Pascale <radu.pascale@nxp.com>
To: asrinivasan@oss.tenstorrent.com
Cc: qemu-devel@nongnu.org,
	radu.pascale@nxp.com
Subject: Re: [PATCH v2 0/7] Add i.MX95 machine and EVK
Date: Fri, 18 Dec 2026 09:34:23 +0200
Message-ID: <20261218073423.2462044-1-radu.pascale@nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <netklzcgngffjfgcq5m2z6fwwj66zy7h2xl55ucw53pomgrgvb@bsljtwcxgq6n>
References: <netklzcgngffjfgcq5m2z6fwwj66zy7h2xl55ucw53pomgrgvb@bsljtwcxgq6n>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0P190CA0017.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::27) To AS8PR04MB8484.eurprd04.prod.outlook.com
 (2603:10a6:20b:34c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS8PR04MB8484:EE_|PA4PR04MB9640:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9a89c644-aca0-4f05-85d0-dc3309bf9d60
request-id: efb1c9f7-1ff1-4a3a-87ab-08df5cd93274
X-MS-Office365-Filtering-Correlation-Id: efb1c9f7-1ff1-4a3a-87ab-08df5cd93274
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|19092799006|11063799006|5023799004|56012099006|18002099003|22082099003|261021121427099003|261102123227099003|261026121527099003|261022115727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: MXNIqlfhVI9slaM2UntJzM0Q9f4k6SIS1gY6OSMRgZ3dIpXLzGKS0wMZGwPN/Ttw2ozup2dZJucfx1h5kA5q1PudCOGq6uZ7hyJfUu6be2sQHsn39DaPM3nv93syWE5D7ZXHylYTXXHITWUVVO30Gh6ZyfBuuDmkIf/8c9nVFLM38MQxnUFT+hUt43LQBdUXCzf0wvMtZWP1mbdumExmKFCjA1VFeDKY+DgzNMvwDxXAZsEOr1ru9fenVjJAHL3TZGvSRk/bGu47o7nD8g/dFXvKgIWuYR6REfXbhIS2UdLWmG3PWfUIpJ++qEb9pm7xs2/1AkCL/LWcnKxmGoAMBRbGJtGJ4CzIErUEsoD03bVL6q5BdzgrxttVOnnQ+nxW96s9PMRiPghZ8uhRxNhIBnuFqoDu6OQCOW/+igAkAvVJYwlbw5oeBzBSH4kVDcMiC8NIydvyGv3fHswsv1tEuyzvhUHzzXqPgAIopQLOyIEXD1T1+UJ9U7n5hZGG7y2mHzUpsoLAr1pBA6Y7tWf6V+SdOduvGikwPisqE/EahhB5nPzO1wl6qVZSYbUPfZRq4OAOPMbam6oYZ4qiuJMVVPrdvYM0Ywtrqbmg0KGCoujNDDK1R/njgoBc9nlJGY5g+zUGy1dQTZ4Euaaq+KnhFBKcTp3YAcbcBipNfH6HQX8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(19092799006)(11063799006)(5023799004)(56012099006)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022115727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U7pbgkoBVhS4iuINB9ck3hdsK/SxXnTk+S4UMnVuXaFXGVa2lFZGJEJOtq8d?=
 =?us-ascii?Q?R92T7YX/anUdhvYB/VCkrhk3FVmKsxVfk+fviix2/U6reQ+NxJ90Ht1WdLhk?=
 =?us-ascii?Q?jlVnS3DpL6EMYkOGXRp8NL85dMrvbYTspSGLDn+Cje31/lp2sV3nuItKU1kf?=
 =?us-ascii?Q?DHwxYHsFCQs3vqfB5dcNdPZUO15jJy3SgTeidi78eSejdX1B2oez8N8dTIFz?=
 =?us-ascii?Q?mgVXTJjSzoX4LhgZIAzF4rK1f8dDBA/FMAXEh1qxzgo+u42jvwvjDl9vMOWX?=
 =?us-ascii?Q?ZrwgfOUxsQIA0daKHqmdOmBk8+qWqTbVpiF7Cw7PZ00iuv3PmfOpoSxjotI4?=
 =?us-ascii?Q?MJjmIlX5H/k/zGcKrxIy0AJtURwFrbj85Fb0St0Us/7iG826DbjkBi2/bLZF?=
 =?us-ascii?Q?jqc6CVSFduoIdoUwZKGCNGbOyC09XHkQVMAH2+tkmOshnylOjkeW26rwBHGE?=
 =?us-ascii?Q?PnVwLFYsWR5u0XhhkE+D5gQrLyk40yeMt57tNNhPggty4uQnsoWakX1/v2Ch?=
 =?us-ascii?Q?4N7CINttvt0JX4xco9YHoN/sDy73r7wEeU+bON1tMIYKUM+EXkRNCZGJA1oF?=
 =?us-ascii?Q?gXGmH/iW2YeZTiNCKn/hDj3yFf+R7pWcgTqUZNbRQm6nR70z/kYT/PoTHp2g?=
 =?us-ascii?Q?GTwT0u28jsFcH/a2qsPHZ6QLqbIeDffVu0LGnmPVsrMA4o4+9j5i8fAXJ51j?=
 =?us-ascii?Q?u3HWuloBPqGuyiIkzVJnpFgmFUIBpZz9oMg8JXBUxPGMHkIXRfOAmZXS8fCa?=
 =?us-ascii?Q?KBkayyMj1SYWALSwJZk34ikngGuQBV0Etgl63eXFYLcmFLqzv0SLVaQPo2Ma?=
 =?us-ascii?Q?duw+XEE8N4JGyAp7q/bEl1VNw9/ktxq5rJfzgP3IGe2MiH04sv5nA/ToTNDv?=
 =?us-ascii?Q?SkgDNkRgAqHRhBPCAHmFRxVIUt9FT4ZknxTQkVKf4+zd234/ClhYm5750mPx?=
 =?us-ascii?Q?iM3bv/Re1xgiHdujX6h0scT+x8+46NKxn4PUXK+s/pNxXLMim+WBIagFBVhO?=
 =?us-ascii?Q?CBRA14DiXTTqiO40usTZ5RLq2MKSjkXHzmUWBYtF9DpdbOlPzVh/CrT1uwH0?=
 =?us-ascii?Q?bY+j8AcB8JGbT2GDY2THQKGrLbBIH+itjoblEjtBbNW8JMDO1lxMdWXE8EkH?=
 =?us-ascii?Q?7ReBCt+ogtQjGx10UXIJAGlC9M95vfkTkHn42QeCadPqqePJC3r2tP04yjoR?=
 =?us-ascii?Q?Qv0RdRUKOPxzJnBnvAlT0BHPx03Au1yyF0AnBb6bCD7vkTEyRDzuiNIDWwBv?=
 =?us-ascii?Q?2KWEg71HqFOmSDRklFGFZBpan1kk6FA037WcTIiSsB9DFBzTNfm8Bwj35Tv5?=
 =?us-ascii?Q?ZRl97zRwdGCn0dLnqzbU8Gp5N4Q2i1ZOVnCixpMDpmv9Lpp1BBnHlb8kRo2Z?=
 =?us-ascii?Q?XFNRKVG5ltKTkEBY2oM/EDNwIwbMOs/fQpTVDtLqI+uUyZBg7Q99Jtj2ARD0?=
 =?us-ascii?Q?rD63ogS1eKdPnTxSOgM2aDWjIbNMYuGY1lYijXhhlidQsSZSokDw9nbrGvre?=
 =?us-ascii?Q?BiNxuX2MHpgbOhyqVps9OGg26FhTsD7WOaA4HTsDvU0PcKhjMYTCz3Dhr7VR?=
 =?us-ascii?Q?njD+a5ljksrKbJIo8xcK0XhZBLZPI92p00UIX+lLhZPO/L9J9uspJ8QjkDmC?=
 =?us-ascii?Q?1k69BNkeaAJtd2/cwN3BwOIRpW/G/ZoOOzbvnTPQXTmUANbuSKKONr7uCUdF?=
 =?us-ascii?Q?gRu/veGB1VraoIsdvWTqPRAhUzaAfIHHjIvR0w+6FLEfYqHHTFfI57rKBjNH?=
 =?us-ascii?Q?tc855C5HOw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efb1c9f7-1ff1-4a3a-87ab-08df5cd93274
X-MS-Exchange-CrossTenant-AuthSource: AS8PR04MB8484.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:33:23.5492 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iVxue+TJVEqR3C1Hyph2xEmI1XvGRMAAbM6RuL87YdXoUUV8moukIqZRLDaixXFXwpL6bXKGdtQ3WGemOgQRHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB9640
Received-SPF: permerror client-ip=2a01:111:f403:c201::6;
 envelope-from=radu.pascale@nxp.com;
 helo=AM0PR02CU008.outbound.protection.outlook.com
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

Hello, 

On Thu, 17 Dec 2026 14:57:18 -0600, Anirudh Srinivasan wrote:
> I am in the process of adding a RISC-V machine [1]. I created a github
> repo that pins each of the fw dependencies as submoudles, builds fw
> images in CI and publishes them as tagged releases on github [2].
> 
> Maybe you could do something like this.

It does seem simpler than using Buildroot, I'll look into this.
Thanks for the suggestion !

