Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0689606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GV5/xRUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NEVULE1P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY85K-0001RC-3Y; Mon, 30 Nov 2026 15:34:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85I-0001Ov-1h
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:34:48 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85F-0005Ud-Ip
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:34:47 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQEw6486627
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:34:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kIbghJlIF9IVGPJ7orDbMt+/VlVc6Z01P8tp3Nc2Ej0=; b=GV5/xRUhN49VDGlf
 rrYDBYPq7tDIU+K3Vxmig6sfjiEAeQzT5TpCCn2Pf9YuGmJCi4J8JXuPN7amlmn8
 jscneM9bO1zwiLEFBo95ThHeJT0Vo5j6/jJYTRDgANwhNIvV3wLS+E7LDGDLfWGZ
 ns1i7F7HPIb4cUfbV1RynMiToEFoB3pLp76lhQ3NVhlbh6zVkjpoXDKMnbfHye9b
 IYKggW5dgtFrmRg1gfaZZZaSUK0RuEnJiRKPpLbur2wvatxiSd9Ag/Enp4qkLGep
 WJvsc+dTltOWeXIqC5mzre3MwYPDQrDp/pUUcPUY4i1NnXVa40L2o+vPH8GwWOGR
 Z1//xQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyja25-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:34:44 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso12860356eec.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070883; x=1796675683; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kIbghJlIF9IVGPJ7orDbMt+/VlVc6Z01P8tp3Nc2Ej0=;
 b=NEVULE1PJp4woRDqoD1Aaw77raC5f+ez0oeq/oN/tY0z/EYsgHlUZM1WSdJBLI1EZE
 Q1u1Bxbmr+u6sb3FEKvjC76clgLjPTdNfIq95nuicxKDU/Vl1f2g704JyJmVbszZZcbO
 RzHdxOc2ccQu8eSYQKXDpD3AZh2ln2lJTK6ElAVbaTCfql97FOYTKe60eIxY5IA1joQw
 0o4KLvYHsdN3liwaZNnaeiKGwo94FLGu6CoUSVkhI8HJqtgu5RHWJL755huPaDeL5FdQ
 RaHi520Hn9mmsmI4Na8LCBNQqCAJVWgVHiCYPVxjzqnEBOdYD0AbMf9+OnAQzlR9KO69
 GI+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070883; x=1796675683;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kIbghJlIF9IVGPJ7orDbMt+/VlVc6Z01P8tp3Nc2Ej0=;
 b=FIxVWRxiBCBqk5zhw64TlbxwsuHXOoOPGABXvvZr0k1Yrp6JzOuF2dOo1Y0NixQk12
 fsOitXwI8Z6rOq9CJR4IZncNOLO5LZT1Ub/cWw/vtw9QoSLKUd2B9MafrSOE967SC5az
 IiBoBYgK6wQ9fFqY/XRVS/amA/HOnKfHIGu2riaD8RBgpT04ReswGEGc0sbdBCrpCA4A
 ah0ci2HblJg+yoS3koo9JjXO5byNapJ00qGsgF253/ikmkZVgOVHnmzYb8JRmEZnjO1X
 d8mcGKw2C9Vf5xAASMn9YdWB+OEE4q5/rv/c5ILE3yztmozd9q4rc0sYGxMeDJmWI9Yr
 rMSA==
X-Forwarded-Encrypted: i=1;
 AL+hErHAOTN3bLuzFFvK/fvHtm/iBfkG6rfiCcoah7oKbbf4dLIRQ5lByOUzudQnj31B+hmAuH9XfRkw+1xh@nongnu.org
X-Gm-Message-State: APuU4Z/73HWzCQ5Owdm1BgeIHZLyKNE/cZpg/NHLHlitHosgcU3RAjmF
 tqME5aNX458w0wjv1XecuoWIf7J3+Sn1GdgZtftfcs3Qu8VIU0CjQvGFc+biJ+ssZ0YBjlGoB46
 +GhpkrZdoF6rmWBmehDBqegFl2BlLW+i31QmKwGLlkUV6CVZilknaMePLOQ==
X-Gm-Gg: AZFdTZdvhg6+AZ4si/zQBVJd0EafPuRKmv3YFJeZlcQ9hj/RsqVzcfC4/qjAGpgdNuG
 3+EB7WI1WAhWnqcDWnJthjzngmang5qC5f1hLfAN+pbLnUmw3V2AsH23Or/El3fr39CQwf/Ro8u
 Vyx+0E6pgL946TmrJK7Y7TZFIr4ARe7A269GqSefY3aviYI1UwAQIXYfNuPqb104/ury68Ep8Xw
 gFPhwVrKvqbiE82q89SLATaN45+j/GIh9Xh1LyI7xvkoSzk6gpWP1ZPBKayWnlMQJKvQhw6/A/8
 Fjcyy7+iM+R5cFZGUUxvGd0tjStPi74IXzt6/hvHW2ebzfWDxg4lxJcizrYUo0i6OlJXYTTMxbb
 5rsZ7+gZx5vqfRPG6TyejmirFQh6aS5nBDOFI0l/moY5r5NydDUcWLcQ17yzpqafF1TX6D5Ri3/
 G4iW/QbpgrKlPWKIaFiAwDUm/y46imHMhMWssOdOXTG3k=
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id
 5a478bee46e88-386b9500827mr23352165eec.38.1796070883472; 
 Mon, 30 Nov 2026 12:34:43 -0800 (PST)
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id
 5a478bee46e88-386b9500827mr23352115eec.38.1796070882883; 
 Mon, 30 Nov 2026 12:34:42 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386ffc4ab65sm17648588eec.22.2026.11.30.12.34.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:34:42 -0800 (PST)
Message-ID: <589294c6-35cc-4256-865b-d8427da10f17@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] tests/tcg: extend the float_madds test case
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 Laurent Vivier <laurent@vivier.eu>, Song Gao <17746591750@163.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Helge Deller <deller@gmx.de>, Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>, Chao Liu
 <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bibo Mao <maobibo@loongson.cn>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
 <20261130201623.159433-4-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-4-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX8K1z2Cx219lq
 L4SLu4MPKk1Vg6kPdnTkYjyMs7Ku8IgwSCk8f+5xD7v7uLx+4rb1hRTOqzZA20ql0V77XEYvEoq
 B09CG1/4wGIbh8CCw1oaExDiYNTeET2RP5y6RelWVNBC72ELBIPpSpC7JvpdQNWqGYoQWoVpR8K
 LrkiPHwMdeRv+w/mU6+6ad0ia7KoJxd86E0GzQR0/rq7RHgpD8HHIV66cjyFCxuw55BXuL1C5EM
 bL6mNwT1LO4ji6pL4oWBqpwkF3LmT74/xHRQh8QNLS2/lSkqJw96AArXrCSpwI/IIKDnpMOFjDx
 inZWwgZD07SsBxQWffWzJijcm34VmkkykgijwNNsdRMYTO/cy1ovWfaTTKpMZXOV5pKvOtQz6xg
 DM57mH4BW0aov05BvuSfVn8nf02BHv9AVA8vFZnUn2Vx/A6agoZHNQFdD1SoMzNcxSsLEFz7saN
 paXY7JJPciqF0ZhfPLw==
X-Proofpoint-ORIG-GUID: j9gqoE1vtf-me9CAuxTfsiAry5FiTIhG
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0ddde4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=FP58Ms26AAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=eXqsEr1UxoJRcNUaSaAA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX1UUDPDYBwYCC
 ostarPBQhNhtxOd1NeWo4Y6Cm6kTExjHwQJ0IBoaHfc6t+++dKYkfXNn0dvDvjQiRcI0nhyX1zB
 cZhTGuCNn7piDm+Wlk296c0HUv/U8EQ=
X-Proofpoint-GUID: j9gqoE1vtf-me9CAuxTfsiAry5FiTIhG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300081
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 12:16 PM, Alex Bennée wrote:
> We have a bug report about a failing case when using a broken
> mingw-w64 and in the upstream bug there where some additional test
> cases added. Import them into our *-user test so we can verify the fix
> later.
> 
> I've regenerated the references with the new TCG helper script but I
> have verified they are correct for arm, aarch64, ppc64 and s390x.
> 
> BugLink: https://sourceforge.net/p/mingw-w64/bugs/848/
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  tests/tcg/multiarch/float_madds.c     | 13 ++++++
>  tests/tcg/aarch64/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/alpha/float_madds.ref       | 64 +++++++++++++++++++++++++++
>  tests/tcg/arm/float_madds.ref         | 64 +++++++++++++++++++++++++++
>  tests/tcg/hexagon/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/hppa/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/i386/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/loongarch64/float_madds.ref | 64 +++++++++++++++++++++++++++
>  tests/tcg/m68k/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/mips/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/ppc64le/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/s390x/float_madds.ref       | 64 +++++++++++++++++++++++++++
>  tests/tcg/sh4/float_madds.ref         | 32 ++++++++++++++
>  tests/tcg/x86_64/float_madds.ref      | 64 +++++++++++++++++++++++++++
>  14 files changed, 813 insertions(+)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

