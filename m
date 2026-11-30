Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50C2606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7CYQqbE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BD9PwIJg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9cn-0008JQ-Cc; Mon, 30 Nov 2026 17:13:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY9ci-0008J3-WC
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:13:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY9ch-0001g4-3P
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:13:24 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKwUwD3812102
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:13:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8GHwiV1xJB95pGVhpK9odI6h46iFmCK/CZyPSz99Kvw=; b=p7CYQqbEYdTWq6qx
 UluORpp5dmpQrvCTZqv+o6DXBzwxkbSBl63zJ8sCVmzqUvlcC+h8KLWiaPWGlNlc
 3Cq9aGMNEUzb3sIDDFPcDsZt/1Mr6c87C4od5GAHNXCTscH8NTYiNDFhSfylJFIU
 wx+/zlH/1kAS31k/XmV2MGVxmxk46fiHFNkn71EILWVlEpy9nBinDv8Rz6st3w9/
 tttTrCxzLUgttBw5OzMKSdz+ocDFrfHq0OzKOeddohGdjaly8JZk1fx27PM2KPTm
 MgIPASuxXW6tIRY9q/4OFEORomp23ulNoa97qiR64mybqU3j8AIt7+PGglRzT91s
 Fwnmuw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg7v0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:13:21 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso12939991eec.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 14:13:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796076800; x=1796681600; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8GHwiV1xJB95pGVhpK9odI6h46iFmCK/CZyPSz99Kvw=;
 b=BD9PwIJgHl0FurNX5MYWVW8Mi1i82tNe56F/Ns8VbVM5pT4YgnVaMddjmyl4DvKW/L
 JliaHooWTz2ZtJjNigwiB2MNzGurwk6uYKc8pRyyWoVYlhtj/SUuaLePBaHaCFQLYsrO
 anT/oZpL/t7ohLbwnNkuyO72MnUyAEOc7lWuJ9jLOQm18eK/MJjGcrAGzsQIZlMUq/wn
 YW6+Kol2nMx7m7x4bkYHsIznfvkV8NloOAa4CT1A6Zb9JPsc4WL1xA2Y1KKlJ+lSqZBg
 rYMQ7ZPq8Z3DIstjawI5Izvy+Tcr5oTYmUbVdepdZv27FHW4HaF/DXhIa3SRIsie0DNS
 rXSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796076800; x=1796681600;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8GHwiV1xJB95pGVhpK9odI6h46iFmCK/CZyPSz99Kvw=;
 b=hfV17iQb682JXmZS6QgJFL1FYx9qsYk7wdo0W22eEoA0AfZjBa4bvmk2jdxTXOxVAr
 Yz59B/NCZUUOFAGakyI8VNrSw4laNG3cCSpq6VujwyL3DGxg3Cw9Zm2IAqjnqrlC292A
 kkjlafzeNkDrb3RZTFd3tMv1hr1MdyDUPPcomIy+68uXOgbU3hdt8JKa1fLxaCrxHao2
 sWIswocvSZx7T0gg5YnBLRqbokxHTfeWTFm5lsaJZLf1Mvx29thq4UIzK3sfbitsChfp
 vGv9JqOevI/REJZ9NmyeX2z09RBYuGZVlfPl7kqIvABgGfKbL1WOCIRUup30rY6Y9SPW
 3AjQ==
X-Gm-Message-State: APuU4Z9js8FM/E1QIMSQUWQEOyE+KtHotvF3D7o2pH/IXJN7bT0Uln9u
 Wh28S2DWA8nXiijYwKmp1oS/mAEAal8heE36L8C4ZaGTNPqA/MJQBSLwklsfNZ7VbCbJI9brMP6
 EE2bb3AqmvpNB1MEj/mQJwu8iCqCxvDb034VyxeOSDQhCo0RceRx7t1QgYouoXKflYw==
X-Gm-Gg: AZFdTZfmOPFYKBCQ29YHFz+05l4fltuJKzSdb7km+hrTLlkx/Xm2D3QgxcGyYJ5YIDV
 xp3CvGqh9Vb0OBdvN8WdLHMzFnXOevUWvpTZrCBGXP+njEepUxHnGwTkMBcXTfKXH5q9zVDE1fz
 7PXTSXCMIQ+3YkyP7O0z/xEHqwRRTBrU5DV3hu+uiwZI306QBnMRYv7wRG7nvAWDZBuEchWQkRQ
 1gZwDqgZgo1uFlbZvSfN6o9ftSwfOn6v9H9V396fxyLnQfuqdpJRZEzpEzEt63Jw/QbWsMEUgZq
 JdYoG2A2yfYJhnhrEFki+WV7bvexQBONp9vLC3QMuaFeGHJ5KRZZZuk5LJDLulveEgkVv1a6fkv
 4+9M51JwGvyJGTaaB2Z7qTw+IMCkgjoaz4wlkwNl7Wh20+tp/qeGvxkVRlSdhjJZpmzmeWFb/Dd
 3r3KFf6iUIiXZdtq9vR8V4FFy+VdqONYjBK3FMivtAcfI=
X-Received: by 2002:a05:693c:42cb:b0:386:b621:d8ec with SMTP id
 5a478bee46e88-386b621dc16mr24090287eec.19.1796076800360; 
 Mon, 30 Nov 2026 14:13:20 -0800 (PST)
X-Received: by 2002:a05:693c:42cb:b0:386:b621:d8ec with SMTP id
 5a478bee46e88-386b621dc16mr24090266eec.19.1796076799678; 
 Mon, 30 Nov 2026 14:13:19 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386b9bdafb5sm69830115eec.9.2026.11.30.14.13.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 14:13:19 -0800 (PST)
Message-ID: <ccc2faec-b211-4721-8613-419b27c306d1@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:13:18 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] meson.build: windows-arm64 build fix, use _setjmpex
 instead of (removed) __mingw_setjmp
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Stefan Weil <sw@weilnetz.de>, =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?=
 <marcandre.lureau@redhat.com>
References: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0df501 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=4g8vOQ240sxCKNJv9IMA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OSBTYWx0ZWRfX4P82GyZOZEBY
 1Lft4ob/PeVYhHmq/2i8QmPcoavmTFGjkk8XLAA3AkS5etKHsP1iNke8c7T0EkP/15sGjWPwwpt
 cx7jnn+7awjLAZO6YmBPEI2bDXArE0A=
X-Proofpoint-GUID: hK45_S2A9olL_9S_izyQDk7U9w77Q3Mo
X-Proofpoint-ORIG-GUID: hK45_S2A9olL_9S_izyQDk7U9w77Q3Mo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OSBTYWx0ZWRfXxMMbdcqTV+g/
 TDosQ7xKwqp+CGnW7bfKlQKLPlhkuglTECK3+J/lkEiUJzAzkmZtGd7nLorZcpLeR2dPpOaUvM3
 Bz07xIKkoBYYdfMBU5LpbgUNEkertBk4EBB+QE5C2M84m0a4cm4svDHw+YhTx9qXApG8pr8udW8
 qCS+j3okxWbdOShyNxtgRkHe4gpgifQfOPXfpJ1c91H2NVN2SCR8jzC+eGgpTL5dl2IbwXEca/y
 SCWPYn8w/cgI0dWIB9BbZI90ho9v10AnGa3dy7iUY9pr9VIAn8UKoeLxc3BrcdIvk6xPEhwFgC7
 PmQns/Py31Cu9p9QVVvACy4YMPFTEcoG6G/lxScIvHAJU5aTUWOkr3vOtsidqc1g/uDm9hnUR0J
 08eVk9r4lvuu8hXCFOPznBcgbU6KdlScGYeLJmFL5Sx2sS6AUJDd8IEfVMkgTlaso9hxBz5sKnf
 RY1LXWaoJTcWCVFLQAA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300089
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 2:11 PM, Pierrick Bouvier wrote:
> mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
> replaced by _setjmpex, which has the same functionality:
> https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1
> 
> This change reached MSYS2 with toolchain update a few days ago,
> mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
> fails on windows-arm64:
> 
>   ld.lld: error: undefined symbol: __mingw_setjmp
>   ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
>   setjmp/longjmp for windows-arm64
> 
> _setjmpex is provided by the Windows CRT, so this works with
> both older and newer mingw-w64 versions.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  include/system/os-win32.h | 14 ++++++++------
>  meson.build               |  6 +++---
>  2 files changed, 11 insertions(+), 9 deletions(-)
> 

This fix is an 11.2 candidate, as it's not possible to build qemu on
windows-arm64 at the moment (with an updated msys env).

Regards,
Pierrick

