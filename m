Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A84606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+KhZ9eG;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdU4i8BM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYA0u-0002oN-T1; Mon, 30 Nov 2026 17:38:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYA0t-0002o8-E1
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:38:23 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYA0r-0001N1-KU
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 17:38:23 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQD322032742
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:38:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 waX9Lhvw1/P82Dwj75NcDjfqKYgepJlJdAjyNlbMDkY=; b=K+KhZ9eG2+p/lXEW
 h8MXZJQdmIN8m48+zr6/M9a7YuWvRNqZ55g9CvKgc2zikH43F1YyIflX9prP2w7j
 39tcw7Q2fCJGIuXj55zgbFOlQi4Y7rVAguCnnsRSLpSVtW6wOxTTg8B3oEodgukD
 VZWf7NdC0dAE8tD+2ob7MGBtSAtm4SfjWkf85LAtV2BkrhLcjjHk1vA+HnX++9Kx
 S5zbgOWgWU7kYb/rYp2M/+oU2zTRRHaP0rERsI6hJUmzQz0YnqGRgD6+rDqqoCl+
 Dj3peK/6F6dr+xAwdUI87stwLRZGfxdnZ+RnHlG+vHvaNI5oTolq6b+5ervU9wZX
 RMQxbQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0sd9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 22:38:19 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-375bac6bd21so10543084eec.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 14:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796078298; x=1796683098; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=waX9Lhvw1/P82Dwj75NcDjfqKYgepJlJdAjyNlbMDkY=;
 b=hdU4i8BM92O/puS/h/x/OV5K3VgA0Tnw4/j4Z9ZETZS5kh8EYG7T5e54CwxTRPgXuS
 ZWpMcxjlbjlkpkT+LT8R0L6c+HWRmBI7PrM60lSrLnCc5tVqfEwtK/bkWXEkp6fZg6ox
 eLmZIzOU98bG61A7EJhcBoo902fpRJ1ci7NoxgaKHbp8ZayaVt3ibvKVml3r3Iim4BnQ
 EXhJwkbbAdf+Q/TaxAlW9fpSeTDxh7XlMS5gu8JcMpD0blyTNSwB+1zncmGwbS5FAOLE
 xJU1TOFfFUGFvYPEKWn7hfcGnkDMli/AUpWHV0zUuehUHBxA92kQrJ/f3+KuCZK2Bmsx
 6ofw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796078298; x=1796683098;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=waX9Lhvw1/P82Dwj75NcDjfqKYgepJlJdAjyNlbMDkY=;
 b=F03d1nNjnr60bztSHGaLwjM8Fbv/nlWsBIVIC+iMwtkIw9R2LrDM/AfCHDecs2izRW
 xQ2xGeHKZc9QS+rBEjYc3EZZQbc4nlx7wNKXBTn48C1JkTmKGqqxz9nXzV/IELbFr6sB
 wEqmS1QkjA50Hdt38LCQcj5JrGZT7FQcX/0IaOljEPhp+9VW7Hloi4c6Fi8h/OVeZipU
 CQqehSX2sEStZ388EHo8Xo3MLCADOS80TPkzpBXhF7Tr2VK2nGwCJ/S3ZckOUa0+S4b3
 uAA7+GKu9GjqEX+H09H0DjIw5GoUyrIJ6kRxVAXthbGhZTyGj2yB8s1Cix/ZKNzTKOaN
 EExQ==
X-Gm-Message-State: APuU4Z+tVbGQFkrDC5MjW9aNcfePlf3LuaDD7oRcgHEzJsdjKeiI/PoR
 ToZjzxCaaBSjpufVjTUfBtL9QsS33L516xmPYMWihaDYnc8iu1K5VFdL0PbTieUCnWkk71hxzZM
 3vcQq8UNS4Jg2io8ZQT2hZ72Cr8uLf9xAb/xGPDN/zhhyjdthNWs676Qh9g==
X-Gm-Gg: AZFdTZcCTcINxcNtK0ZFNjD0jkIfSKOBXarACBFk67yX0T1luqZUxHycesOr7hc594B
 l56ZzqSolCJERFQirGOtlVDVyaqzca7GqJVb4Snsqwu+vWPMdR/Ycn+HGCNCwSexIeL7smgJTNS
 7dis7Q0JrCjX7EN/9FMFpaTrzAbsNPdWIVb78e16f05nrLvWBlGVmDBCvOkjcoD+8zJQmfUbGqQ
 OJ5sXG0pyTZh2x0Lkig5Py+dXRqAVLPGXeKKcOmhiAMZH89FWCmDMK2OZzNfCvgHg/47qNrZSkp
 HB+X/TnZgM+d/XMkV+YEuGhT8mQ4uHWaDYPkii9KIjlln6WFsZ5MBvlV3Ek0l6B0dVf2xtSwP0J
 6v9UQnUhQSk0TE8/x9b/Xm4UDtkeYbGxB7d/et4tmrBkBTQjRv6lJXqMcCB8AWtLAzgQCy4ToYP
 81lQOa14mwmrZ3xHQQkwVMrYzD+pr9EYvMAIEUXgO45ns=
X-Received: by 2002:a05:693c:20ce:20b0:381:761b:f335 with SMTP id
 5a478bee46e88-3856f94eda0mr34273204eec.6.1796078298248; 
 Mon, 30 Nov 2026 14:38:18 -0800 (PST)
X-Received: by 2002:a05:693c:20ce:20b0:381:761b:f335 with SMTP id
 5a478bee46e88-3856f94eda0mr34273181eec.6.1796078297622; 
 Mon, 30 Nov 2026 14:38:17 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385f68bc0adsm97404151eec.13.2026.11.30.14.38.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 14:38:17 -0800 (PST)
Message-ID: <741c45c6-fadb-4703-9458-85b3e80dc916@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:38:15 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] meson.build: windows-arm64 build fix, use _setjmpex
 instead of (removed) __mingw_setjmp
To: Mohamed Mediouni <mohamed@unpredictable.fr>
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Stefan Weil <sw@weilnetz.de>, =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?=
 <marcandre.lureau@redhat.com>
References: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
 <A878B68C-546C-47C9-AF30-37B2A09168D0@unpredictable.fr>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <A878B68C-546C-47C9-AF30-37B2A09168D0@unpredictable.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0dfadb cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=xAQfmbKKIbPc0aZLvkUA:9
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: nTJpKDK30YgtyyFgoz5f8tI_POGBakQ0
X-Proofpoint-GUID: nTJpKDK30YgtyyFgoz5f8tI_POGBakQ0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX5u/0SV0InVW9
 3vLaS/FlH0rf387OdV1g9ttpAKKDmAHIca5p5aem09VrsRwGby9X4+bSouCPCWbCYojWWguB08d
 tlKQOugbdGSK9c7nYGf2kUnqmcR7cj0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MSBTYWx0ZWRfX3NbXzXYK4uK8
 SgBzme6mGb7CXbqZB/QyNM+HKaORLAmbdLeZnNrMq80iZsqihG1ak8EuhN5QulzJra79Kyf42dU
 koyiBw3iIStwT5Xr3Bj3ItwbSQyhq+pJmc7PzCKhdTIhFBAuvIsvvTzi27v18RUrWbiANHki6vp
 KptNyuxzt6kLggFeatt3IYmeKw7wvFlmuac8k3FP6Zt8MLAQ+Kz14Sw8pyFWdEnm0dy+35sg+Fo
 CU2hTyxJOmSlsV3it5YkaQLDUlGJd2vlmMQxsZU22Z5xwn5+7xZ1sDGG/+4yvQzgMQm33EERI2P
 4+05ddFGXJAs1kVW7LchLRGqCP284yH1oVkvYkrccQEWfoClIcaRL50vK4h1QL51MOZ8vm9WjUC
 EBba8JIlFhvyAKaH0bPwoQOMNLerVTLtrw2RGioaBPBzjZjUiDCHGXyUBMfxjIHoCJyM5BiKBv5
 QRzQm0HNP876OHf2CyQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300091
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 2:15 PM, Mohamed Mediouni wrote:
> 
> 
>> On 30. Nov 2026, at 23:11, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> wrote:
>>
>> mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
>> replaced by _setjmpex, which has the same functionality:
>> https://github.com/mingw-w64/mingw-w64/commit/326b51ef75c4dde099edb063a573b7d114a93af1
>>
>> This change reached MSYS2 with toolchain update a few days ago,
>> mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
>> fails on windows-arm64:
>>
>>  ld.lld: error: undefined symbol: __mingw_setjmp
>>  ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
>>  setjmp/longjmp for windows-arm64
>>
>> _setjmpex is provided by the Windows CRT, so this works with
>> both older and newer mingw-w64 versions.
>>
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> 
> Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
>

Thanks for the quick review Mohamed, I forgot to add you in cc when
thinking about a list of candidates for this patch :).

I'll wait a few days and send this on friday if there are no other comments.

Regards,
Pierrick

