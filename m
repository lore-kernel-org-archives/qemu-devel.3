Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A8E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Df8BLw7A;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fA72833Q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYT1i-0002gQ-Ps; Tue, 01 Dec 2026 13:56:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYT1d-0002fZ-5y
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:56:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYT1a-00014G-2N
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 13:56:23 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1F7Etc2931572
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 18:56:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Vcor5gMNyXQ04l5gFeim2h672Pk8twj33ey2Jx5gKCc=; b=Df8BLw7ACQll5pxX
 FEZk8VGHURlx82SJcGj40/mTrpm3PbZxdVK+CDJ0yyabsip4eRKpgsL8owLWWfSd
 zgb/ViBB8OJyqGkBs5z29wmfr4tP1zY5VfTqK/esqOg0kY05dxVsDQc5lYoQkTyS
 MHTF7hQ2FdR8tToK5YuVYMC7bJXnBzd7sn5hYzji6CnxmcoPXPrzlKTwYEc4cvPe
 4BXtkKpIFAZZtnw8Q7lEU6cSiMOuT6DswuX/DLCOWsDzP6Q+fIl6E4CXyLzzNgrK
 YuC5/50hz8Feh3hUXl8ct/Ruq8e0gxd6/5lFWFNZGUao2MZ8P7O4ObDzORX10+PO
 CQQJpQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb641us-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 18:56:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9493e89d4f9so1590554185a.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796151378; x=1796756178; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vcor5gMNyXQ04l5gFeim2h672Pk8twj33ey2Jx5gKCc=;
 b=fA72833Q5/aNJ0fuKz3lrQj5SAzoEQUvsaE3hG5N5pQ5r9d6/vq38FEU0/Ww/s7oVl
 ypBOJ53309PM7yrYDkYDNoLROLjZ5CadrbeKWZ6HIQOoUEM5uCC++OQF5er4dcEv18L+
 aY2IBfGxzCUTglz0tp57keRkMe8B9ZtHQJpeH092U5g0DQk8Y5Nuu9bl23pHo7RHIz9v
 UumgwD1qkirR/m+5DbbViMQInqlOUW0ya7hX55iUvVJcqQgyXnBCx5VFIo3IHTNxiyM3
 NSQ2pxw/mmRTS6srxBRLAV3DhpAwwMTWjpJNj3RgiO77Z9UebEmodkBqvjN78b6X8Ckz
 dkIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796151378; x=1796756178;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vcor5gMNyXQ04l5gFeim2h672Pk8twj33ey2Jx5gKCc=;
 b=hMGM1sOxGk23mzFHuD6m0jeo/ctlvWmbBBYK17VWflKoQWym/fXtE842VnZowPD39J
 XSYacpEqfz1mk/FqHoTKZMCwaH1EEvvBkxcjKD1fXy4yB8sEzro9u2Zmqluccn3TVOCD
 KYS3UU7+vNApJORl5KEaVdYImu3TSgkZmtz1ED+IR90iW0nzWuVOva9szayIVPtjqtnc
 uHODmkm2U4DpOFX6+DADo4LY06okgoCfkFRay9+MTbppIsirWtrvsFTQWfE/b9mL66H6
 ZK89h7WLGm5Y95dNz5WdMohfLHi382LYUaUlPVUwRfIRnEcRGc17/prxmwRdR6RzLNW0
 8A/w==
X-Forwarded-Encrypted: i=1;
 AL+hErEkWmOdEX9PesAaeP/9Scj32ffVrZ/F6Wf7tnLuKy5Gj8yzosmpO/SttFyzAUODyZk9Vq3Grg5RVDJI@nongnu.org
X-Gm-Message-State: APuU4Z8dPu6jRQACQeuDkg+NhRRdiS5OIGhomCreVRN+3sDCFxiThw9d
 uCfEiHTQX61+z+Pf49hybywTBrsHMqBRmcCJXDqhbMXb1f0IDbJxoWPS+/J6MINkhf2zsbQ/xiX
 T8Ej64zWHOWbufsD/wbD6lZoBExrHl6r3J9NLIo2mcAT3/w/dOk68MvKpww==
X-Gm-Gg: AZFdTZc7mMmw4zztdWDrYYDCfjZ/tWX/x6nkgA4ZU2aEJC0B4f0GKy2ObY93r9+x7mb
 2c4AsRyylXiRiugOl7JyoNdti6HduFBYGG+Lg3756XbIo5Bj+0hORf1P1T0atlnneFR9FaNiTxI
 4hVdVXxsoGsvDUmogPcoCvH96vnNseWLbFAvIFXVnWGmqtstZI0a8oui3fEclh5dZcKP41benc9
 XZnqG3irDZn9CQunomvK3ObNB/AsXlrk8l61GQzzdu/DqPLn4hFhGykpx/IcTaHCwWv7rvUoVlL
 PB8S3g2bCXLKP9hRih6SJn9olEqhrfOJqPA6AaPrkcVLOgPM1+C/sZQVcsKBQ+/jMq+zHqgqQFd
 aMItf0Erb/HJUtl4utMToHuzqNSICLpf40faL92zlM29SPRqc7Ow5u07zL+Hw8Q2WrS7B3tGhmQ
 QN2WbCmbd/hB5dREBG9UCpAAFKPlUjnQ==
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id
 af79cd13be357-94a0b4dba25mr3295542085a.11.1796151377947; 
 Tue, 01 Dec 2026 10:56:17 -0800 (PST)
X-Received: by 2002:a05:620a:a104:b0:94a:b4d:b085 with SMTP id
 af79cd13be357-94a0b4dba25mr3295536885a.11.1796151377308; 
 Tue, 01 Dec 2026 10:56:17 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442995sm1091691635e9.2.2026.12.01.10.56.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 10:56:16 -0800 (PST)
Message-ID: <48bf78bc-173c-4bb1-8230-50e465a0a95a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 19:56:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] meson.build: windows-arm64 build fix, use _setjmpex
 instead of (removed) __mingw_setjmp
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Stefan Weil <sw@weilnetz.de>, =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?=
 <marcandre.lureau@redhat.com>
References: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3NSBTYWx0ZWRfX3R307jRlvQ4v
 WzfmVxeDr0LigMiICEFI/SIRMlwAEE7F2Y1vAhy2uz1Ro7VSRJ8FixwYayckqUpWIjuGe1dM6y5
 dU4icc6zaRYYe4a0pHa7WL20xJsPBKU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3NSBTYWx0ZWRfX45S1fdZQEWOT
 a3R4SAO/zNEAw2HPWskN/rbxB/6kgWfeSZlsdNDucRXLjYBMdL5UTJUsln/bWZhHNd+HpTXQGv6
 9ldnzGZgoaAmb87vocjjblUC1wCEO7BDlZFpWoBjlzoh1JOKRIuJPFfW/RTGXtd80A8RtYMZXGP
 qIS5azRp5GASk0eBzS0ce+sDj90wCitiZMXAhMyXPqyTOmjPcnzNo1o4E4qvP5NVfIh4mPdN3lY
 pGkmU2HNQN4aG7ZSWwjgTzyLPgEP3StlQYuHB3ZvWc1g0rL870dojjtRRRPODYI0uAPEGIr/hSu
 0fT4VW40fW/Iy+q8G0qebCq4Zd6BG5lxgZp7jsHw/4ms0cgYcWYjRmeSyo7miOhP7wJIqnEW2Ua
 36W9shTUPT6yjN8QYwsUI5ladVg21Bv3xrwgGQpazTg9HATHNk1+LqFOBVYPJOoOO9UNHGdRBy2
 yCvOnEYgfYhmts3zU4A==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0f1853 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=3apw8hxOkMODGs5luf4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: N6xBDyFnLOvfhSuRuWuaakcfMJoR0CaN
X-Proofpoint-GUID: N6xBDyFnLOvfhSuRuWuaakcfMJoR0CaN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010075
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

On 30/11/26 23:11, Pierrick Bouvier wrote:
> mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
> replaced by _setjmpex, which has the same functionality:
> https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1
> 
> This change reached MSYS2 with toolchain update a few days ago,
> mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
> fails on windows-arm64:
> 
>    ld.lld: error: undefined symbol: __mingw_setjmp
>    ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
>    setjmp/longjmp for windows-arm64
> 
> _setjmpex is provided by the Windows CRT, so this works with
> both older and newer mingw-w64 versions.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   include/system/os-win32.h | 14 ++++++++------
>   meson.build               |  6 +++---
>   2 files changed, 11 insertions(+), 9 deletions(-)
> 
> diff --git a/include/system/os-win32.h b/include/system/os-win32.h
> index 22d72babdf4..f3896763cdd 100644
> --- a/include/system/os-win32.h
> +++ b/include/system/os-win32.h
> @@ -56,19 +56,21 @@ extern "C" {
>   /*
>    * On windows-arm64, setjmp is available in only one variant, and longjmp always
>    * does stack unwinding. This crash with generated code.
> - * Thus, we use another implementation of setjmp (not windows one), coming from
> + * Thus, we use another implementation of longjmp (not windows one), coming from
>    * mingw, which never performs stack unwinding.
> + *
> + * mingw used to provide __mingw_setjmp, but it was removed in favor of
> + * _setjmpex(env, NULL):
> + * https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1
>    */
>   #undef setjmp
>   #undef longjmp
>   /*
> - * These functions are not declared in setjmp.h because __aarch64__ defines
> - * setjmp to _setjmpex instead. However, they are still defined in libmingwex.a,
> - * which gets linked automatically.
> + * __mingw_longjmp is not always declared in setjmp.h, but it is defined in
> + * libmingwex.a, which gets linked automatically.
>    */

Do we need to add libmingwex.a to LDFLAGS?

