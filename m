Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81D3606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=njLgBzew;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M69oQ/ch
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrcz-0007q9-DY; Wed, 02 Dec 2026 16:12:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrcw-0007og-3h
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:12:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrct-0007n9-7M
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:12:33 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2Kj6M31248722
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:12:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 A9Y+mpX+Ji/dlKmGtwFnUFBuxYa7l69McEC3atvR6jA=; b=njLgBzewlocH2SQw
 j0BjkzrQRvR/VM+aXLCMu/PEZ4XK4OGBzZ8xwNc4KJR9+fP4iKi2bsMAWINHrXY7
 OjvsjJ/mFxjMxSAUWPg0Yxdxo0Jr9tEBkQzBVRP06LYjTCpgfuErA2g7CS9q8u3I
 woUAfIjNbV2KgL6vG4LEJeCfDE4d6SFWqAEZFCmLywfP5QPTyzbSkIBEbg63AmIz
 SSMXfK8O9DzgLbQt9ILMFKvEO9JDekawK0C5O+HB15pZb3l8noRdgQmqaWxtNAyt
 NecC8sEUHnCxpFZvazJoR05ZMYmP2+B/ue/lkhosng0ue+cSXAn8cv9r3wWmc0mW
 h5oO/Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a29vc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:12:29 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso13516515eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796245949; x=1796850749; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=A9Y+mpX+Ji/dlKmGtwFnUFBuxYa7l69McEC3atvR6jA=;
 b=M69oQ/ch7JLqu/OUR84EmB6YG8bFrpA+PEh/rbOFXFYEQQTM/TN+ykjXNs6VYChvms
 lVlYv6iPPZ0YvG+HFe+2rskL07NITeOYVX/lwjhrpYOeaQJtI67NHVjZRmok6xDd5kB6
 VvXA2lk+2jPBnNVSAEQtQAOV5JraKWwVXzH3lznWjmCOTTmuUE7P97rMEE3WB46mUSqy
 2JjH4Q0KwOmCkXFxYhLpX5xhpiAPMYyvoYOruNkERIyoSPocIgTgOnrN3f2xpIjnSc1a
 4I08neEM/Zdy4iRvmVRlyn2wcijj2aAm0I7e+rL4ZC+/CFtv/Ox1sKNue1ccJ53B7oXp
 UX+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245949; x=1796850749;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A9Y+mpX+Ji/dlKmGtwFnUFBuxYa7l69McEC3atvR6jA=;
 b=BmEtPVKYz6yjnctfImVLXglh4ot1VLW+44B8pYw3B2nxorowZEZ/lMBULX/XmEXTKH
 qlPgmQNnOd0XWI+45KQXgf8wUUtEMxxrQ88e9dwrkn19gi2tFQO3xnq1OcKo7X9ivwsS
 7fzIg0oClYC1JZEj2KYdIB9JLJ6OIP6feTFaQSzfVsfdwga/rce0Fyxbq04SgRbRhBdF
 I71aWalwq/4RyL1iqpiXQrmZm0jxxSxBYZBfKAIs6iHLAM+tkIJLkE0wPe42MUFsqxvB
 f8MLGstI1Hdzh1Oo9fSpy0+W9jDal9ZY2pll+owmSa8+VP6Ww4R0QslNzj4JMjofyYym
 gBlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGKAr0ipK7Cv1ULJUQlbWJA4s4PYZ5vyr0k/2Go8lL8CDOch6Bj9lye2isQ5bUFQ4u3ptx3crjtw3ry@nongnu.org
X-Gm-Message-State: APuU4Z+OLzmpOU/4yksaIZLbjnJDZeD4Cbl6/XYMcZr3sMJVbAGr+zVc
 MGLCs0Srktygwj8PuMfJ6Fp+RaQz6l0szAgAWAPM/R8gud8bWmkxnoJ63EfV1ykJ84OSuZiArN8
 7BrLrrssBb+KSOPtBdP0ltQJLujEmtdAo3zs4kVrAnYPSGkcmGN/vOWJbiw==
X-Gm-Gg: AZFdTZeHHTcpIZpxxnsB8A8FNCDRmXI7kH7NZpY8pVPjdMwyYWHDlDUz/3xSzs6iwLo
 hTcj6CCFyCAKzoAMXkDFUXoGN9630c4eAeMpYFOfOjmqAhQJD9JIO7n9++CvDcKnPbd9+i9cYwT
 S2YKrZCMhyFGbyjuRMxvLSFNDnhzZJQCjaH7zK7xFDoy2daaFGbVjb44nYyobmfGB/7BV/fjNzh
 bXKuZHO6YUhUR8sg3UN01NSnrWFAwu9DOuAHip2kdmg1R+Pw5tZSmrY6LRykVupGhPEnwoJzEqW
 tRjwn+LWWOFEz+1Uwj24QXMZfeBKd7klApTE9+TLBcz38bXJqphikohIZdmvy7Z+OyDRYK+SULN
 NELxWgTbvaJard5KkfE7jdqAXcqQ//BeCpRmxHIv3Yb+fso0Fl47gU7Sg+YUzp+uQs42YpEf9oP
 AckVSqAF3k5lkHSm7Cpa8NYx5uuxyQqqbdw9UdTTZdRg==
X-Received: by 2002:a05:693c:415c:20b0:386:f868:8caf with SMTP id
 5a478bee46e88-386f8688d11mr17525721eec.8.1796245948980; 
 Wed, 02 Dec 2026 13:12:28 -0800 (PST)
X-Received: by 2002:a05:693c:415c:20b0:386:f868:8caf with SMTP id
 5a478bee46e88-386f8688d11mr17525691eec.8.1796245948472; 
 Wed, 02 Dec 2026 13:12:28 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386aaae4960sm85623060eec.18.2026.12.02.13.12.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:12:28 -0800 (PST)
Message-ID: <2adf5cc8-bf58-4d8b-97f4-9dece40956ab@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:12:25 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/6] tests/tcg: extend the float_madds test case
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>,
 Weiwei Li <liwei1518@gmail.com>, David Hildenbrand <david@kernel.org>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
 <20261201113005.394788-4-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201113005.394788-4-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: srib-AJnX3ceadJIPUTDCzNB8KLt7ctj
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1089bd cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=FP58Ms26AAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=QXsUhRAnazo4I-oLpL8A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX4J0q8A9pfx+e
 tL4hStK6aNvrm7m7ZWV7kJ13ritBo0BI31/Wn7oeXFdudlcJgeJxsmsvoELjojvMwi6uO56VfPJ
 8heuxo+QTgSkTvpL7gN3XINLAdT3VMmjEfo5v4bbDgXxddIlSQWRr9Ig+YqedegUYDsXE0UOmfR
 2icPuhfOeChIvtUsrAkPONvOvdZxBX5Oxw9Dz9YpSW+h2WcXhQtlovg/dI2pt/FVvNPn5gf9pS7
 7SC+6IrRNTq23zWgUTxjS6JQIiITnjQIdvgrUmJ9Dvumin/161CHbSkkW7dUp4VzrksSp7zQOwN
 fE4SlFTky4ySjmRB6LT8hZh8gOgMUwCY6FjKNUDs9rnySEg/BzN/9KvyJxZre05/6eoyHLeloah
 9S2YLcatQSOCWijD+FLd6YQGYoV7hmXjqI9mekQjN11ia7dsN/SZvmJwIrCzJgUqIIaHgKGAaq9
 SUZ+8wdwavNjcK7HO/A==
X-Proofpoint-GUID: srib-AJnX3ceadJIPUTDCzNB8KLt7ctj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfXwTbeh6ktM+AK
 0zUFx7SLQLKPy8u32HtdWD2XxH43Q35de2nQf1KDbSoBJEQMz73khRJgXxWiumzId0Hj8sSTK5x
 N0uBtFHLFhQZ5zavn1YKeQvthJ28Zys=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020084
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

On 12/1/2026 3:30 AM, Alex Bennée wrote:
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
> 
> ---
> v2
>   - fixed the refs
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
>  tests/tcg/mips64/float_madds.ref      | 64 +++++++++++++++++++++++++++
>  tests/tcg/mips64el/float_madds.ref    | 64 +++++++++++++++++++++++++++
>  tests/tcg/mipsel/float_madds.ref      | 64 +++++++++++++++++++++++++++
>  tests/tcg/or1k/float_madds.ref        | 16 +++++++
>  tests/tcg/ppc64/float_madds.ref       | 64 +++++++++++++++++++++++++++
>  tests/tcg/ppc64le/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/riscv64/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/s390x/float_madds.ref       | 64 +++++++++++++++++++++++++++
>  tests/tcg/sh4/float_madds.ref         | 32 ++++++++++++++
>  tests/tcg/x86_64/float_madds.ref      | 64 +++++++++++++++++++++++++++
>  20 files changed, 1149 insertions(+)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

