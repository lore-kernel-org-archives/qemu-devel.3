Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AF9606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JgoO4WFy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hi4eX9xe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sC-0002gg-V7; Wed, 16 Dec 2026 21:05:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s4-0002cc-5O
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s0-0007gj-Ms
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:27 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNtxAE1361691
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3VV1Bg9j+1kwBV8RRsh1WLh1vl0tCFiKeb8dE5a6/Zg=; b=JgoO4WFyk7HyjEft
 0VEJxcejQ0mTX+/DUr1CJcfZZ3EX3rpws/vb9IRexaazfjIPT1keoJLyS+mRegVW
 f0FrV4fP57np4wxR7YFRCQT4TWvIzD8OHelxhTcsk+0HC4YUCXveMhHCicCrWS8e
 sZuDnGDtIJPdA6reiC/0xchSk4yT0dOOxWmcLqNWbvLYh7+LfL3LK7wu7zr59S5B
 BB63VF2oCsyEH5Yu72bkbPiB6GxcyRV/rFqoqZMpgM9kV5qcQY5PSGYDAwOS4DuK
 etCTnSyO+c92AqKiOMCsFs3Q2v/CBylmt36Fp8AUefoqKo5LSEhYdk+na/Jcg6iJ
 lhJLeg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhysk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:22 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386c3309469so337562eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473121; x=1798077921; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3VV1Bg9j+1kwBV8RRsh1WLh1vl0tCFiKeb8dE5a6/Zg=;
 b=hi4eX9xesQUCs5BlMNX/TIXuA7kwV3wu7ACSR9Ck3gG0dzPmxvIZ8tuydJqZmsbSTr
 Hq2tbxDVY7PQALNdGHOSTKUQUnW3z3NQAmIoW1IIqy5UzFa+63L4/MN1+XipTh1Sydj4
 Eqa/Q++hwXSmK9yfgTLoXzKs7Gk2oGJSjszpRduXPvigBF0+pyTp91Hpyonm0UkWJ/ce
 b0A+1grC75G9dNI6NEpyzxHa/RWb3H/xPcOsnAasBNktFB9+ksHyjaOpwak3Ha0BHxyB
 vH4fg4qxj8mDL5zjYBByPzyfRVsW0RULDWRBmIEKwhnrgNzFqaylz04fsYsb+S+SIPIS
 L5fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473121; x=1798077921;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3VV1Bg9j+1kwBV8RRsh1WLh1vl0tCFiKeb8dE5a6/Zg=;
 b=o1a69KBpPceVLL8ezKQ8DLw9InZ4woAEwvd+UBo8pHMa3r5WuYubUxi9ktd1eZ3FIc
 3ywN75/lRh0//+VZo8xVXJNSz2d+nk2ZqgeYtF6YCfLwSv0vv/FRdvSyzPtKQvH5BImE
 B6f3eFBt7j2S4oQvccKaGuAeqxkHTnF8KHn+31ZXvCCudpQ+gRd9RWbWwIUF8abWbzaJ
 09N8OIavmPsO192p8KLQn45aICd8U8bQHIla0K61dg4nhj3MGh8gpHjqYGJQCoavocYa
 j/eypuzTvaWgzuhaKynDS5/CTDYkmVncN+2pDOwYE1YpG3Vr5yrzdDkLF9Uv31SH92m4
 L5xg==
X-Gm-Message-State: AB4q+uHhiGRo8S3PCl9b4aIJvn8B4zm0zb/R8/pODLrWSy4TGf/veISF
 fyZw9ewB0BM6S8sGgbcXoMMqJrroxMkajbsI/pnnDvWczwRh+6lCuIIO7zZM6vM1lvwOhV+ALnW
 LUwAnx8GNXW5q70LPE5IUS8jqwnca5G1g9BTytGSK5RjTbbdbbReeveT1uLgaH+j3KA==
X-Gm-Gg: AZFdTZeQnuohVckflBADABSoROXc5DY9rnrDdCbCYlkUxekWXc9VRp+6gaIsfrdVhvX
 LA/MMgSJo9XHJvnbpDu+644p9Jp8E9Y29Dw1Rvyle+spGtXLpClFWCuIh4VK6Jzu1T2/iUZIzRe
 pZ+CcDu/7yG2JowI0Yj+LAenPGKawWBZReMhGrg2TwTdSmpMWFQ83v/JsRnH5t9HKS2ltKQnTcj
 oobsD9YPnNftMaLSCFID/twWp2t5StDkZdBeIMiciNmhR4relJPS6mvTxhDv7Pc0pXSAbQWMgeB
 pqWR6U+VWEi9tg7rOoft8NgY2nmZd62hQRdx3Y3CH3XGstSHpzuo87HusbQfWmtGqbOhLaPjjKq
 afHvksJr1WWgbtRNLiHaFDXsdYbsmZ/aH08FtEnBkPtJp43sgQ2rG+0yqhUUC12Np0oZYesWk+g
 tfY3XXnQCiEzq1PZXPUe5AUYK72GfAd2WZ
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id
 5a478bee46e88-38a726a8166mr250499eec.25.1797473121517; 
 Wed, 16 Dec 2026 18:05:21 -0800 (PST)
X-Received: by 2002:a05:7300:f60b:b0:389:f672:a6af with SMTP id
 5a478bee46e88-38a726a8166mr250469eec.25.1797473121057; 
 Wed, 16 Dec 2026 18:05:21 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:20 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, qemu-stable@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 05/35] target/hexagon: fix QFloat overflow at the largest
 exponent
Date: Wed, 16 Dec 2026 18:04:33 -0800
Message-Id: <20261217020503.579134-6-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: ulZWeHzzOYC1l8WxA_mdTk9mCqTVGDhf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfX33vYmaNaRIaB
 cFhOIgrqraA/om8yrvz48CPvfuenLfq0Tv4OBDFW3pHBO1RGzeLInnE4SuIKWjapWgDyMogXILn
 ZLj2Tc/bfIQ4qRvIJ5XdTdTOgpzliks=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b234362 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=O2vCNSdHVEmkBw8Q7ogA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfX8GOgg+eb07xu
 WLfcZyQs998zX37/pUvo2Ca8ofNB2f/b1+nfKrl7F7k4/Fwe/KwHmPcyqSpPhEdWDhihsQA7oMJ
 u0MT4RW0QtnEuiksDUlahbJpKSeRNclagRlgxWopu8hPhs616J3/+PMR8Mbg+DaLPurOAgCj2F7
 1aps25MJzwfR7Bp3vc+zStzMw19Kl/NzYaesqB4tt+8k20xANA1SarqFC4XwCmG/iaO+PEmVgEe
 ENYaCvFgHdwco6OYs9bmEf46itR4jqN9S6KtWA1AwJpASRNoHm5XdVt87IYU1AGJ0P74dR6bKFS
 1crHbOceVLLlhe9rY2mp3VGcJzNOgEi2xsM4+ImU8toFwAA3h7gG3MEV+txHn/2zUeTnM1YDAXd
 ukjZIO2UyvPgMVSKSREM7tr3sBTQYl3aFpZRRmIqNepKlUj0j5HPL1E2ugrP+2McNOUtB7mEG1A
 WwmiFhHqHFjFMgJlAig==
X-Proofpoint-ORIG-GUID: ulZWeHzzOYC1l8WxA_mdTk9mCqTVGDhf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170007
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGxhcmdlc3QgZXhwb25lbnQgb25seSBob2xkcyBhIHNpZ25pZmljYW5kIGxlc3MgdGhhbiBv
bmUsIHNvIGEgcmVzdWx0Cm9mIGV4YWN0bHkgMl4xNiBpbiBxZjE2IG92ZXJmbG93cyB0b28uCgpG
aXhlczogMjYzM2RhMWUxMjdmICgidGFyZ2V0L2hleGFnb246IGFkZCB0aGUgUUZsb2F0IGxvZ2lj
IikKQ2M6IHFlbXUtc3RhYmxlQG5vbmdudS5vcmcKUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZp
ZXIgPHBpZXJyaWNrLmJvdXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJp
YW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRhcmdldC9oZXhhZ29u
L21tdmVjL2h2eF9xZmxvYXQuYyB8IDkgKysrKysrKystCiB0ZXN0cy90Y2cvaGV4YWdvbi9xZmxv
YXRfdjgxLmMgICAgfCAzICsrKwogMiBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAx
IGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3FmbG9h
dC5jIGIvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3FmbG9hdC5jCmluZGV4IGJjZjZlYmNjZjRh
Li4xODc3MGNmMTNmOCAxMDA2NDQKLS0tIGEvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X3FmbG9h
dC5jCisrKyBiL3RhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9xZmxvYXQuYwpAQCAtMjc2LDggKzI3
NiwxNSBAQCB1aW50NjRfdCBxZmxvYXRfcm91bmRfZXh0X3BhcnRzKHVuc2lnbmVkIHNpemUsIEZs
b2F0UGFydHM2NCBwYXJ0cywgaW50IGV4cCwKICAgICAgICAgICBwYXJ0cy5mcmFjID09IFVJTlQ2
NF9DKDEpIDw8IDYzKSkgewogICAgICAgICBleHArKzsKICAgICB9CisgICAgLyoKKyAgICAgKiBU
aGUgbGFyZ2VzdCBleHBvbmVudCBvbmx5IGhvbGRzIGEgc2lnbmlmaWNhbmQgbGVzcyB0aGFuIG9u
ZSwgd2hpY2gKKyAgICAgKiBpcyBhbHNvIHdoYXQgYSBuZWdhdGl2ZSBvbmUgbXVzdCBiZSwgbGVz
cyBvciBlcXVhbCB0byAtMS4KKyAgICAgKi8KICAgICBpZiAoZXhwID4gZW1heCB8fAotICAgICAg
ICAoZXhwID09IGVtYXggJiYgcGFydHMuZnJhYyA+IChVSU5UNjRfQygxKSA8PCA2MykpKSB7Cisg
ICAgICAgIChleHAgPT0gZW1heCAmJgorICAgICAgICAgKHBhcnRzLmV4cCA+IGV4cCB8fAorICAg
ICAgICAgIChwYXJ0cy5leHAgPT0gZXhwICYmCisgICAgICAgICAgICghbmVnX3NpZyB8fCBwYXJ0
cy5mcmFjID4gKFVJTlQ2NF9DKDEpIDw8IDYzKSkpKSkpIHsKICAgICAgICAgcmV0dXJuIHFmbG9h
dF9leHRfb3ZlcmZsb3coc2l6ZSwgcGFydHMuc2lnbiwgbW9kZSk7CiAgICAgfQogICAgIGlmIChl
eHAgPCBlbWluKSB7CmRpZmYgLS1naXQgYS90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMg
Yi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKaW5kZXggNzdlZTFkN2NiOGUuLjcyNzVl
NzRjYjFjIDEwMDY0NAotLS0gYS90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKKysrIGIv
dGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X3Y4MS5jCkBAIC0zNjIsNiArMzYyLDkgQEAgc3RhdGlj
IHZvaWQgdGVzdF9xZl9lbmNvZGluZyh2b2lkKQogICAgICAgICB7IFFPUF9NUFksIDB4YmMwMCwg
MHgzYzAwLCAweGJmZWYgfSwKICAgICAgICAgeyBRT1BfTVBZLCAweGJjMDEsIDB4M2MwMywgMHhi
ZmFmIH0sCiAgICAgICAgIHsgUU9QX01QWSwgMHgwMDAxLCAweGRjMDAsIDB4ZmZlOSB9LAorICAg
ICAgICAvKiAyXjE2IGlzIHRvbyBsYXJnZSwgYW5kIHNvIGlzIC0yXjE2ICovCisgICAgICAgIHsg
UU9QX01QWSwgMHg1YzAwLCAweDVjMDAsIDB4N2ZmZiB9LAorICAgICAgICB7IFFPUF9NUFksIDB4
ZGMwMCwgMHg1YzAwLCAweDgwMWYgfSwKICAgICB9OwogICAgIHN0YXRpYyBjb25zdCBzdHJ1Y3Qg
ewogICAgICAgICBpbnQgb3A7Ci0tIAoyLjM0LjEKCg==

