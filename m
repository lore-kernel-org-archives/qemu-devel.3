Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84823606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MksfzG99;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bl60LETw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1UR-00027Q-KK; Mon, 30 Nov 2026 08:32:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY1UN-00024X-7X
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:32:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY1UL-0002DN-3s
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:32:14 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUD8DFT1056878
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:32:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 LXB5v/jgfVcMDexcZshJKEL8ICNgTv/2cwbPuGVyfzY=; b=MksfzG99NaTYhiZ0
 Qyk1HuJMZXMcI6PSg5I0oRDuN84jH+YKSv5sskY+/o9e4MP1g6+Ml+mg8m4BNK3t
 wCV6dmy+aV6+XeQ/mzRM1Ez4ci42Ck120nUBebMtJfE9omvVC1BF5MIpUoesxbFB
 4UTHo6HE8XMtKzX9YqLk+XzVw0t6IFXro3rgwDGoJdoj8LB6inAB91wyyBxSm6Ar
 3HvcB3JPVQQFuECZDtbUXOZjqc2wALPqp4g33vgm0hLcC4xxXWdiHWMHFrci3Hp1
 OYzYp4PccqbXQjRFGY6bkidD+F60NiYjiCcCEOIJqkykoqCF1uXwBWvsULieWhYb
 ElfevA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhf1e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:32:10 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3869865a304so10709196eec.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:32:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796045530; x=1796650330; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LXB5v/jgfVcMDexcZshJKEL8ICNgTv/2cwbPuGVyfzY=;
 b=bl60LETwMgRl+/Iw4opOpjxEZ7iQru1/Fh4Q0e+mRscPXHmN8O4+amc4ugnGzIYp+F
 nMAANsYS7yKlnzCW6ieNCnVhId5Myp7RRWaA+dLumTc1mkAsHaoThRjcW9z+MHcQc1gq
 vuMzfACDHRKr43yRwczedmN0mmWiCB4o2YC96pBHqxfM98TQM6NdUUm0yPbzHAEX++ks
 VMxHv42xauqNG6ACcUH/w3SRUZUykR6JzJbgN2Lb3BkPwH+AyBSQ1LqiU04J74EBdYP/
 U7aR2Ww02+BgWwStliCxLO4ONTJOYsiHbMOd9WUemwDruKmx/uyOHoTrbpz488thMMYu
 CrmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045530; x=1796650330;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LXB5v/jgfVcMDexcZshJKEL8ICNgTv/2cwbPuGVyfzY=;
 b=M3JdcF8pzVItRkgRmbRe8kVOTpQoiM+a2/LEwPQcJg1Ce0y90784L2W2e10QGY7ZWH
 thD9nyRhCjO4Wta2J/24X2rTjYyM69EMlLBlGtnS4RuSZuGLPsDHm+NDGL/qUsNIoDHW
 aLdaQFZkqbgfFhENOXdklzJ+i8MT2meli0id5YCdsoKDnRSy3QB6c1t//plGHrRoaV3F
 pYKQPRncMIsJ0RtvQUdTQ+PSKt0HdC/4K9d1My9y/CXhFfNkrBsDyo0mMgUBqT5XIpEi
 yH14lAV0lRtDmBHi2BlzezUcwy9+IHKz9ri7xcm5A3eZ+pLyrUV9N9XTPmzP2i0x/yuu
 gAEw==
X-Gm-Message-State: APuU4Z9r2WkjwNWjhNxEDTEPpR+Q2HuE531TzEdFiE3GFIZ2KqV04+h7
 aJJKY++ImW74CfAfrEIPlwq/Ga6IgXWiw9wQ1LNBUBSLlBYynSLwpW87H3TGhWbgYWECdS2xZOD
 AYzlBZfypn3OQiL2Qz1ne3pCn+SavEU4VdQZpWS/UMJkWwQfvR8Yr65IbHA==
X-Gm-Gg: AZFdTZeSV9USXjKIFcezrsqRJR+lXxO7f5a5StkT7DFIJlpkEfrGyP3OiVBo6mSOfAY
 GhVY91ctcjaEKAtTN/7HJK0GBB4gJ9U3GxOagzf7/s7vgkqZmOFnieFsLTg1EkCl9ki2YYbl1pg
 7E0iY9ruBplH1w0PuX7zyKhBHcQGdh9LPYXjxhHrnNGzRgwE0OgEFVxIkrn+sYqqEcgVd5jUXij
 1QAgCBaGxhvHi58d5qQChzUe/bQPCHMzQybbtcFwmZ8RsFb7kltlWhvSrCm3PjAcbQFoZz0kSoV
 Io7palHsdrkSjysqfCF2yZAfDNPQa5U0tnHsPDmMRQHpJIOZqzoGRYo7DsRSgpCkhZF2uMCvCWP
 zSw42GwkAj/tjBaB+zJmjyhEgpceT80WXPPXkhps3N7Iyh1mJ9VT5F5CafHhYVR+sn+q1CrH7km
 coGh22SMB2NL1VKwlRb2LPpEbhPzmHQ/FnPLt9jbrm5Sc=
X-Received: by 2002:a05:7300:f0c1:b0:386:9b72:274 with SMTP id
 5a478bee46e88-3869b7211e9mr29375182eec.39.1796045530212; 
 Mon, 30 Nov 2026 05:32:10 -0800 (PST)
X-Received: by 2002:a05:7300:f0c1:b0:386:9b72:274 with SMTP id
 5a478bee46e88-3869b7211e9mr29374838eec.39.1796045523887; 
 Mon, 30 Nov 2026 05:32:03 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386992b404bsm84261607eec.1.2026.11.30.05.32.03
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 05:32:03 -0800 (PST)
Message-ID: <53bc909f-c0ce-4794-813c-306718c86ee7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 05:32:02 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/lcitool: Switch to a newer version of netmap and
 check it out faster
To: Thomas Huth <thuth@redhat.com>, =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, =?UTF-8?Q?Daniel_P_=2E_Berrang=C3=A9?=
 <berrange@redhat.com>
References: <20261106063103.21061-1-thuth@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261106063103.21061-1-thuth@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX1Y4B9ZiZzYRJ
 WNB2L681jPZ4gFJ8WDv2myCrOgQSa/vO8tejINubwckyRGd4Y0GHP1SW6KjkXJIfIxC3OTvJqhs
 4SHSkmKKH3UK29xwbsNWlAj53iE4+w9K2AcFmtwdt32b7HmAxFsZlo1cd91sE0aVTe2/07CSWT7
 GjMHMVMimSuXX9swUE4aZhcGjMxDJ34i7mxxuBagCOVX4FbJhxgjxV8TqmyyfP4ZDQKmEMyS6S4
 tuzyOtOc+dFdLt5Y9ggt08pd4NfNV0OTBAe+j45/Ou9viogUI7HsZy+BfNNlamwTnnWf5Pe/XeJ
 e2QkkLapVkWR8LCZl4zt5MD6ajHgXpom+NQYcZvvLLdXnDfG/BD2OgaqVtNpZSFkb39NpTh1JDR
 UJ3YL1FXF8/X1hxFDfY/1KWyPu4HAWFbg5NqVuDX/H4k18tLuoG94+ldMNPlNi99ICj460iiA+s
 f25mtB5JCHcyTwEaDFw==
X-Proofpoint-ORIG-GUID: husoyVJh6dtdIVSW8WEj4nX7-lc1R6h8
X-Proofpoint-GUID: husoyVJh6dtdIVSW8WEj4nX7-lc1R6h8
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d7ada cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=37pvPIjoEhJvAkar:21 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=20KFwNOVAAAA:8 a=V-3R-uBVgntzASHydRcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX3ywSyNp7w5dI
 uz3AqzgIwbFMa1WFIcaY3pYTx/avo7t/GSnEvJZxFdhQ9QuX9IeNrx9HKiPL1WU2AcaGRNCeKJm
 umQIB4YsYhdChi1/bvqGjYr23ToUga8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/5/2026 10:31 PM, Thomas Huth wrote:
> Netmap v11.3 is from 2017, so this is way older than the oldest version
> of other features that we support in QEMU. The newest tagged version is
> v13.0 which is from 2019 - still old, but at least it's the newest one
> with a version number, so let's use that instead.
> 
> While we're at it, also make sure to check out only the revision that we
> need, so we don't waste bandwidth by downloading the whole repository here.
> 
> Signed-off-by: Thomas Huth <thuth@redhat.com>
> ---
>  tests/lcitool/refresh                  | 4 ++--
>  tests/docker/dockerfiles/debian.docker | 4 ++--
>  2 files changed, 4 insertions(+), 4 deletions(-)
> 

I had to send a PR for 11.2, so included this one also.
This was merged into master (9cda597a1a3903d090e8e55e23f5b8a859da88ab).

Regards,
Pierrick

