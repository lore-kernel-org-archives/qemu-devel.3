Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD9F606A338
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F8YqvudV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOsry0x6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcsE2-00054i-A2; Sun, 13 Dec 2026 17:39:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsE0-00054T-WF
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:39:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsDz-0001Xe-9g
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:39:24 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BDEGbgI072890
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:39:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qpyuhqejRkwNkwFftFituabXu61hfJxdDv/YfWfu048=; b=F8YqvudVJ+LR7yje
 yfzkhDM370HUCdW+r8GlMMcnWz7ltxyCKeXpY3xi1snAuefLCEmoiRQclelOLCQR
 z9SUfH5L2CZ6tDP6azm6Armh6B0UMui0i2gxN553jotyZPMxNoeEsWeOQ98cDr4+
 nteZQ0jSFNJotwEULRtRp+qMUHysrmI6/ZnyS1JO6MXMN8DsFKDJiCBKioGpm9qY
 oWXuhe8QPcHPA2cE5gljZ1ogrBfIhENYCF/y1o7IxZ+ebyHBNyBtbHSyAeSPGZlt
 r0b/cYubVUrAeKeULIciXkJHaVDFoFLZZNBeC3Hate8XjsDb1VKyuBsGco5eY6zd
 xYiSDg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkumdj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:39:20 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-923c287b30eso53466696d6.1
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 14:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797201560; x=1797806360; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qpyuhqejRkwNkwFftFituabXu61hfJxdDv/YfWfu048=;
 b=SOsry0x62tsat117hWNN36ZsTEc2p5TGf80Z+HKWCXlD2vfZilFF75vFrwKU6gmcUG
 P+GgpW4NEm9gpswfyCkk8k9SIrw5JjWOvLuYXnWsQ7rb35HjJeraaKXjxWraM7ZrXVNj
 im8TGvhBmetZs0IERoYeEoVxScF+D/DUUCWjtVqpgoUga+/Bjd1hiw4Aac6bEpWXwVTJ
 DH70ewKdV4H20uQiw/CNUZbv0PJU3FwUCXNdwRUcAg3nSVj/RHNlmVoTpEuqgTcIhr3q
 wI8epiNz74psnodUJD3BgsjBz+zrYhuj7l3Aei/Dknx1dIqZhfSRt265U55mLQrTEr1f
 ZDlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797201560; x=1797806360;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qpyuhqejRkwNkwFftFituabXu61hfJxdDv/YfWfu048=;
 b=Y/hOwwE4SilABYjyKiL8Dra2K7Kr5WVwLShQSLNOm+AFORxOBaTS6XlqQhq+P006xC
 EBZ+4nOG/WgUfWbZSJ2NcIzeP441I7qED3TcOkMPSeHI0Zb5gHAu6KO1YU8dcenH7UwX
 j2MKHkDoRj+C5VojuVCZx4xXOA4I+f12zvlolA3yey+8xcAjxsRcg1YJ5K6WL8ktbFpA
 qPAlQdxJ+dj0G0ftzXC2XHHrSnW9kAeBrUZYtO5E0RT8Y4W+Gh038Hm7qj6RO9JfTu15
 8fUpQs+feqXuu5BV8oaF+p8S46qf7AhFGO3Z6fC9ipRXybPWBpH2ngMeUJKi3V8yZNQ8
 2saQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEWb/S6woAJc4NpjAEczr33heAJcV58MLc0jX2x1nqg/8ModLgEobfaB4Pak9Q2epNoVabxMwVOzXv2@nongnu.org
X-Gm-Message-State: APuU4Z8y+s/FD17YV078EgfuH0EqhKkq6OdFkM4v2oyMK10gJ6wBGorX
 d0NphZSjywRBE8MJn9Ld3Sfq0hG5Lc1GTR8flP2GuPFNArQSlVwyKID6fhiO3WLm8slLguryKD+
 vzhiFo8fW6exmfpmA7XBAAOOqnkOWoLdO2Ei0RNqbdtIgNr3VIv70uD+ABp1gIeCkCw==
X-Gm-Gg: AZFdTZeVejnWfWtLxV7roAyGTIq0MTT0Qg/6VPPkYmwXeCUhHl0DnuyGKOsovKI1bUl
 ihXfJ8Yzoq48jfN6QItAzUQzYEcQPTOiqRzelzRCgtPDKMhGCeeoEMVjVbVCeTpqgfzPi4bBlHY
 1c7pJpfAJEmcva4WaafQsjLy1bflGl4Kk1SboRONzTQcRmFoPRu3zyrH+fU6FX+wicWW3aYGfpr
 pekcm6YF7uGU3qsRoauU2nDSMqN139fLGtO5QH45o4U6YAxwSwo6EqDU51GaWpffP5coP3bT9nq
 NgNylaC4MYZ0t1j6zIm8kwG3ysr99O7zYl00F5xozAfAIhegNuuAwbdfennDl1DEgisfN3ZROr+
 f7BxdLVJLHyXGoeKFartilVDwgWCqAE3iXylo24cUOg8NdspUILYu7avEbSMUFHSQbYWkxdUVLf
 ME9UlaQM0mPVavYawwhA==
X-Received: by 2002:a05:622a:488:b0:55f:4ae0:e069 with SMTP id
 d75a77b69052e-55f4ae0e31dmr54873441cf.19.1797201560312; 
 Sun, 13 Dec 2026 14:39:20 -0800 (PST)
X-Received: by 2002:a05:622a:488:b0:55f:4ae0:e069 with SMTP id
 d75a77b69052e-55f4ae0e31dmr54873121cf.19.1797201559790; 
 Sun, 13 Dec 2026 14:39:19 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc27beed39sm263450435e9.1.2026.12.13.14.39.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 14:39:19 -0800 (PST)
Message-ID: <fd81927b-3e90-448e-86e9-1ed3de5fb55e@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:39:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/51] util/interval-tree: Introduce
 interval_tree_free_nodes
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
 <20261211234202.2345016-2-richard.henderson@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261211234202.2345016-2-richard.henderson@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OSBTYWx0ZWRfXwCazDijL2xCV
 fTfqjutU47BeDu6FzLFbUtetr7d6LYE2dhJr8VW3oBHAcssxPM/5vCH0K6VrQfbUFa3cWdwsHjG
 HuvqF3PtSGZTexfo/yMV1dp8hUv4Caw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OSBTYWx0ZWRfX4zHycZVcSyfJ
 2jYkPNjpJ61wpYNdQO+6qsuaZk0cK3Rz6sa1mMHQa7OJ+G3DcS24k+0/EOP3tAkOb3rDQWP8Ziu
 itrJhC2vcmQw0UQYZFCLK0T2gOACj5E2iHZRPLqXB6Fdr2MoBWz6II7oRnvpf1aesojXQfFyRwd
 k5FNd9QmTqUXUFp0enFLRIw2Evj7Mbu0119cREgfp0dfjXtSGH/L30CL9q/qZmhqvEKmr8YIfJ2
 XdBhvANIpLb69qN2Y192p9xCcRhyt5RPfq88HkymY0ViK+9KR2MVp4nHb0q0590e8lMjxvCsWud
 dr/iONFzJplOBZMH9QFgXkWF5NSvYFUyi9lXe0/HSz1hsVKsWnF+uhjxBjMnNZnssZ/qm4OeY+C
 cNIHom08WjyRpvOYX8MOdrNjiuEGnTmnspruopqKFF9imo97h8vwkFPZbiNj0dLoibhaJmUOGAh
 81bVfJ124ZVC/AKtE+w==
X-Proofpoint-GUID: uNp3pZfHZaEhgzaKQgsNYgFhMFYa4DjJ
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1f1e98 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=iPEC6oSDDCxHgGmncMwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: uNp3pZfHZaEhgzaKQgsNYgFhMFYa4DjJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130089
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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

On 12/12/26 00:41, Richard Henderson wrote:
> Provide a general-purpose release-all-nodes operation, that allows
> for the IntervalTreeNode to be embeded within a larger structure.
> 
> Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
> ---
>   include/qemu/interval-tree.h | 11 +++++++++++
>   common-user/selfmap.c        | 13 +------------
>   util/interval-tree.c         | 20 ++++++++++++++++++++
>   3 files changed, 32 insertions(+), 12 deletions(-)

> diff --git a/common-user/selfmap.c b/common-user/selfmap.c
> index 139dae15e8..1c65f5880a 100644
> --- a/common-user/selfmap.c
> +++ b/common-user/selfmap.c
> @@ -134,23 +134,12 @@ IntervalTreeRoot *read_self_maps(void)
>    * @root: an interval tree
>    *
>    * Free a tree of MapInfo structures.
> - * Since we allocated each MapInfo in one chunk, we need not consider the
> - * contents and can simply free each RBNode.

Updating the comment is trivial:

* Since we allocated each MapInfo in one chunk, we need not consider the
* contents and can simply free each IntervalTreeNode.

Anyway,
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

>    */

