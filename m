Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D22606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGZrgtSx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaC/HnWy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYX11-0008R7-20; Tue, 01 Dec 2026 18:12:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYX0Y-0008NY-JE
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:11:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYX0M-0003hk-Bc
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 18:11:24 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1Jciww2727205
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 23:11:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EjDqvGfjmLZ+qX3VDSaKqx1cYuXGyNg9+S3LvBP1ZuY=; b=RGZrgtSxydfPsQpj
 zw3sOl3338AiKJPdqlg7CFMf1oQPHa4kzjNSL5MYGW0CTZk6UNLb41gVmgtE+m/X
 VA3z6tR5Ko+QlD1EYUnpD87xCZnc2thGnfOSzeiCEcd/OVHh+2klAUBcHDQK+E0A
 fNOimVj8ftGo/TVf30RBMPPCtdptsbZ8HwmR4f3+4ABIP+r0vasRIjjAkFVuAxq/
 M4PCTeOiVZmG9uHoV8ieE6t77MCVqRkcUOFViPvNyB6lGLcbu8fJBCN5lSF19XQY
 ar/219xv38M2tt37aGnqsWIvymGpYIu75xESzIhzFVbTZMlnSII6BKcgZWq0Mpwk
 /yfjfg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k08n7w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 23:11:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33713e5e6daso18158772eec.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 15:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796166679; x=1796771479; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EjDqvGfjmLZ+qX3VDSaKqx1cYuXGyNg9+S3LvBP1ZuY=;
 b=ZaC/HnWyVrPPyowaaUyAA0oh1qQl1F2i1tVK6eOsDOiy9sz2Cygden++9PtFwLgXsp
 bHhq935mIl8pcpJbik8UH3Ys3cJcz/rw3Yv1gyDABz8XI9L3GL+PrFtbaPrDqafPrSgZ
 rTSmJD5mFKiElzeZmK8B7dqvzPbgy1+l80063W3xQ1ewb8pBSYIN7ifzwetFvlL0AtFi
 P1b8DxNwzPvvXVnTuxbYXpJTghx9ZmkECdBlAoylL8YmxzYPx3ynudmWCalmxw74LlDN
 RUj19ByfC8zR5W5gy6xDzF7pqn2zRFuW6zWk9a1KhNYP8aiMke1OxBn4nTRqpjShTDLQ
 aT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796166679; x=1796771479;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EjDqvGfjmLZ+qX3VDSaKqx1cYuXGyNg9+S3LvBP1ZuY=;
 b=W/aUF0eJSOzn41akcuvT9cMbM//DWrAcdNkbU8/0/ICATB8sDTIP6TRnS7N/zp+xBt
 PxoswgalfQvgI1xvC5+F277eU3Xw1Kmq4Qnmi8sbhLEimWBH8a+hqJS9RI4Ysk2VonFd
 4QW66EBl7MdmaXbi1+uKzgcWUwEzU+eZh1oBUxYu9yphYkgml448S1Sy9vRcT/ubNxB3
 f6POJTizEMk1dWSqtjShk4V5R+Dw8nPN2Zb4wO66OtMu0b2qnma2vPIpW6BCIPoEiEBO
 HtFgeTNWT7rT+SFo5hZJIVJQNReGliBzaRecB6uzjOJDa3t7fVKJhcPYWnNovA7j2aq/
 8TfA==
X-Forwarded-Encrypted: i=1;
 AL+hErFqbha+wrXgGbotxUELjXzLRuLKkQN6z2MffrNyIBpBshxpfhUx2lsGMEJRknMtZbgJb6cMZGLZNtdl@nongnu.org
X-Gm-Message-State: APuU4Z9MIL1kd30olkkvUcwCvgVfGw+bvzhrnnOOufChh5SyiAjD8/wl
 Sbl8hBYPVn8BuqiclH7KlY+axTHR76yE954vSDLo8tvpQCKhGGaMNIm/iXa3QpBQQmBcFFWFfUO
 b8VqiSLB0c6EPQutLiMw+xb5IsFjjOPZXFG0/q69McOKBXVAqb9c9VURo/g==
X-Gm-Gg: AZFdTZfu24BXRMQkVazaUtR0lFmGTme09OIh6BTsMB3L7GK6OrR05yYO20EuUnrahAB
 fw5t5z5MYh389C1TIbzrxOFEhIHc9OHHjZ9Uon7+QhjDBEUvN8O6DtbVVrB/1FC6e4hA0vImSa6
 54Qe2siKDSJezCnMTX0qs1/tb+NpcOXzeQzILfT81jt/Vu125pqS5LvyFrc6SmYmFIm18HeFLi+
 JaE4pbvORjdoxPvQncXy5PVkjjWzFJHaswxS6FzSE79laKCcuGAkkthyoapy0ZrDEgGRuDCjgDo
 ADxhFfrIm/E2KIvJgDbhkk9UCkZFrMBh4eEJNVqMYRQFVlpr7w0jO3k162NRYoSh4hrghsroQeA
 +RZ+Sf7pSsNP89HN/q+kNP4L/hNCnzS7duKqCPyGpQaH7Sql9HYWi9Pw+87IMznGveUk/gwviUo
 8bgZQiQWXz0X9gvKkf7ZKIwUkOa4M3lWZnTJ7WZSrxFQ==
X-Received: by 2002:a05:7300:6782:b0:387:2e08:8085 with SMTP id
 5a478bee46e88-3872e0883dfmr1301402eec.31.1796166678949; 
 Tue, 01 Dec 2026 15:11:18 -0800 (PST)
X-Received: by 2002:a05:7300:6782:b0:387:2e08:8085 with SMTP id
 5a478bee46e88-3872e0883dfmr1301365eec.31.1796166678309; 
 Tue, 01 Dec 2026 15:11:18 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386992b404bsm95340968eec.1.2026.12.01.15.11.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 15:11:17 -0800 (PST)
Message-ID: <be39a923-56a5-448a-913d-a8a677a8e05b@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:11:16 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] linux-user: retry ignored ELF load hints for PIE
 executables
To: raaller <ralerrdirsardx@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, laurent@vivier.eu, deller@gmx.de,
 peter.maydell@linaro.org, alex.bennee@linaro.org
References: <20261128223749.347734-1-ralerrdirsardx@gmail.com>
 <20261130225027.115785-1-ralerrdirsardx@gmail.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130225027.115785-1-ralerrdirsardx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA5MiBTYWx0ZWRfXx5l2j9SE0wNi
 ZyDkK5hlRbz7sZt9w4W6RLGOMI1tlzIjte1+QSuz6naS5rRUGuEZuxGr+Gd7RDyfxagj9DCfUVX
 0ekq8DfULYRoPRDXfQ1xafRX6JYLg74FO4SvBCvTSdc8N2kvSVS6CMw4/eBH6LoSd5ymKfo9qs1
 uWSg6i3aUiUZRAIeLUum2OAYSAzwLmTQpnj85lB0bD0LFsHxHED9lsLnXgJSFryFk1TsGBpEEmI
 tSUYzemzU++tmYmwku54f2/bO8AfT3q6sDo8dMikMEd59KXyr/VVPxY8zWJkxU+BvdmHASWKRiL
 YmN99vHbrCRZiE3mSWMo+sBk11fLMF1rsQM7Q7kfiS4dpAf4mZAAcNxD0ORzpMD0W6eZJHiVQ1S
 +vN/RVMNg5ukomjec+170tSXIpnJHjDIGkloDdgvGIGQ5vvy3Nv9iEPHEu6NPC8AjJ71PZUWqbp
 iTj2k3nlD9kSOiz8Zeg==
X-Proofpoint-GUID: i56nyJalpLiN4Cn9Qo45IxgtyxSXiHnB
X-Proofpoint-ORIG-GUID: i56nyJalpLiN4Cn9Qo45IxgtyxSXiHnB
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0f5418 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=n6RZno8vT-kzrEZnnaAA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA5MiBTYWx0ZWRfX6hIymanzRxUF
 YuwaWQKmZ99FI8pJmbGLNtLEdV+UCT123utUIC5Uxj8XVgjL+pfsrF898wLJnpeNSlv12Q7+rug
 UCTbxIxzFTYvlCn9iPUelDwvhgowzF8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010092
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 2:50 PM, raaller wrote:
> From: Artemii Mashanov <ralerrdirsardx@gmail.com>
> 
> On x86_64 hosts that cannot map the preferred AArch64 ET_DYN base,
> mmap() may place the main image near QEMU's host mappings, causing
> subsequent brk growth to fail.
> 
> Retry with lower page-aligned hints for main ET_DYN images without
> reserved guest address space. Add an AArch64 static PIE regression
> for heap growth, memory access and restoration of the original break.
> Allow individual TCG tests to select static PIE linking.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4645
> Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
> ---
>  linux-user/elfload.c                | 24 +++++++++++++++++-------
>  tests/tcg/aarch64/meson.build       |  1 +
>  tests/tcg/meson.build               |  8 +++++---
>  tests/tcg/multiarch/linux/brk-pie.c | 28 ++++++++++++++++++++++++++++
>  4 files changed, 51 insertions(+), 10 deletions(-)
>  create mode 100644 tests/tcg/multiarch/linux/brk-pie.c
> 
> diff --git a/linux-user/elfload.c b/linux-user/elfload.c
> index c188fa0..f45326a 100644
> --- a/linux-user/elfload.c
> +++ b/linux-user/elfload.c
> @@ -934,7 +934,7 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
>  {
>      g_autofree struct elf_phdr *phdr = NULL;
>      PGBRange range = { -1, 0 };
> -    abi_ulong load_addr, load_bias, error, align;
> +    abi_ulong load_addr, load_bias, error, align, mmap_hint;
>      size_t reserve_size, align_size;
>      int i, prot_exec;
>      Error *err = NULL;
> @@ -1073,12 +1073,22 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
>          align_size += align - 1;
>      }
>  
> -    load_addr = target_mmap(load_addr, align_size, PROT_NONE,
> -                            MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
> -                            (ehdr->e_type == ET_EXEC ? MAP_FIXED_NOREPLACE : 0),
> -                            -1, 0);
> -    if (load_addr == -1) {
> -        goto exit_mmap;
> +    mmap_hint = load_addr;
> +    for (;;) {
> +        load_addr = target_mmap(mmap_hint, align_size, PROT_NONE,
> +                                MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
> +                                (ehdr->e_type == ET_EXEC
> +                                 ? MAP_FIXED_NOREPLACE : 0),
> +                                -1, 0);
> +        if (load_addr == -1) {
> +            goto exit_mmap;
> +        }
> +        if (ehdr->e_type != ET_DYN || pinterp_name == NULL || reserved_va ||
> +            load_addr == mmap_hint || mmap_hint == 0) {
> +            break;
> +        }
> +        target_munmap(load_addr, align_size);
> +        mmap_hint = (mmap_hint / 2) & TARGET_PAGE_MASK;
>      }
>  
>      if (align_size != reserve_size) {
> diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
> index 2033356..e3aeb81 100644
> --- a/tests/tcg/aarch64/meson.build
> +++ b/tests/tcg/aarch64/meson.build
> @@ -8,6 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
>  # Base architecture tests
>  tests += {
>    '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
> +  '../multiarch/linux/brk-pie.c': {'pie': true},

Seems it's only used by aarch64, could we move it in tests/tcg/aarch64
instead?

>    'pcalign-a64.c': {},
>    'lse2-fault.c': {},
>    'test-2248.c': {},
> diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
> index 01c0aaf..32e09a1 100644
> --- a/tests/tcg/meson.build
> +++ b/tests/tcg/meson.build
> @@ -35,6 +35,7 @@ tcg_tests = {}
>  #           'exe_name': ['provide an alternative binary name'],
>  #           'test_name': ['provide an alternative test name'],
>  #           'cflags': ['additional cflags to compile test', ...],
> +#           'pie': bool,  # compile executable as PIE, default to false
>  #           'depends': [meson_dependency, ...],
>  #           'cc_feat': 'feature name, must be present in cc_feat_cflags',
>  #           'qemu_args': ['qemu command line flags', ...],
> @@ -324,8 +325,8 @@ foreach target, plan: tcg_tests
>        # return a clear error if user misspell a setup entry
>        foreach key, _ : setup
>          allowed = ['exe_name', 'env_var', 'expected_output', 'cc_feat', 'cflags',
> -                   'depends', 'gdb_feat', 'gdb_test', 'plugin_test', 'protocol',
> -                   'qemu_args', 'test_name', 'wrapper']
> +                   'depends', 'gdb_feat', 'gdb_test', 'pie', 'plugin_test',
> +                   'protocol', 'qemu_args', 'test_name', 'wrapper']
>          if key not in allowed
>            error('unknown tcg setup entry \'' + key + '\' for test ' + src +
>                  ' (possible: [' + ', '.join(allowed) + '])')
> @@ -438,10 +439,11 @@ foreach target, plan: tcg_tests
>  
>        # build executable if needed
>        if exe_name not in built_tests
> +        static_flag = setup.get('pie', false) ? '-static-pie' : '-static'
>          exe = custom_target(exe_name + '.test',
>                              input: file,
>                              command: [cc, '@INPUT@',
> -                                      '-o', '@OUTPUT@', '-static',
> +                                      '-o', '@OUTPUT@', static_flag,
>                                        '-MMD', '-MF', '@DEPFILE@',
>                                        '-Wall', '-Werror',
>                                        '-O0', '-g', '-fno-strict-aliasing',
> diff --git a/tests/tcg/multiarch/linux/brk-pie.c b/tests/tcg/multiarch/linux/brk-pie.c
> new file mode 100644
> index 0000000..a3736ad
> --- /dev/null
> +++ b/tests/tcg/multiarch/linux/brk-pie.c
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +
> +#define _DEFAULT_SOURCE
> +#include <assert.h>
> +#include <unistd.h>
> +
> +int main(void)
> +{
> +    enum { SIZE = 64 * 1024 };
> +    void *initial = sbrk(0);
> +    /* Keep heap accesses observable to the compiler. */
> +    volatile unsigned char *heap = initial;
> +
> +    assert(initial != (void *)-1);
> +    assert(sbrk(SIZE) == initial);
> +    assert(sbrk(0) == (char *)initial + SIZE);
> +
> +    for (unsigned int i = 0; i < SIZE; i++) {
> +        heap[i] = i;
> +    }
> +    for (unsigned int i = 0; i < SIZE; i++) {
> +        assert(heap[i] == (unsigned char)i);
> +    }
> +
> +    assert(sbrk(-SIZE) == (char *)initial + SIZE);
> +    assert(sbrk(0) == initial);
> +    return 0;
> +}
> 
> Interdiff against v1:
>   diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
>   index 14e9d78..e3aeb81 100644
>   --- a/tests/tcg/aarch64/meson.build
>   +++ b/tests/tcg/aarch64/meson.build
>   @@ -8,7 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
>    # Base architecture tests
>    tests += {
>      '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
>   -  '../multiarch/linux/brk-pie.c': {'static_pie': true},
>   +  '../multiarch/linux/brk-pie.c': {'pie': true},
>      'pcalign-a64.c': {},
>      'lse2-fault.c': {},
>      'test-2248.c': {},
>   diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
>   index 9c9698e..32e09a1 100644
>   --- a/tests/tcg/meson.build
>   +++ b/tests/tcg/meson.build
>   @@ -35,7 +35,7 @@ tcg_tests = {}
>    #           'exe_name': ['provide an alternative binary name'],
>    #           'test_name': ['provide an alternative test name'],
>    #           'cflags': ['additional cflags to compile test', ...],
>   -#           'static_pie': false,
>   +#           'pie': bool,  # compile executable as PIE, default to false
>    #           'depends': [meson_dependency, ...],
>    #           'cc_feat': 'feature name, must be present in cc_feat_cflags',
>    #           'qemu_args': ['qemu command line flags', ...],
>   @@ -325,8 +325,8 @@ foreach target, plan: tcg_tests
>          # return a clear error if user misspell a setup entry
>          foreach key, _ : setup
>            allowed = ['exe_name', 'env_var', 'expected_output', 'cc_feat', 'cflags',
>   -                   'depends', 'gdb_feat', 'gdb_test', 'plugin_test', 'protocol',
>   -                   'qemu_args', 'static_pie', 'test_name', 'wrapper']
>   +                   'depends', 'gdb_feat', 'gdb_test', 'pie', 'plugin_test',
>   +                   'protocol', 'qemu_args', 'test_name', 'wrapper']
>            if key not in allowed
>              error('unknown tcg setup entry \'' + key + '\' for test ' + src +
>                    ' (possible: [' + ', '.join(allowed) + '])')
>   @@ -439,11 +439,11 @@ foreach target, plan: tcg_tests
>    
>          # build executable if needed
>          if exe_name not in built_tests
>   -        link_flag = setup.get('static_pie', false) ? '-static-pie' : '-static'
>   +        static_flag = setup.get('pie', false) ? '-static-pie' : '-static'
>            exe = custom_target(exe_name + '.test',
>                                input: file,
>                                command: [cc, '@INPUT@',
>   -                                      '-o', '@OUTPUT@', link_flag,
>   +                                      '-o', '@OUTPUT@', static_flag,
>                                          '-MMD', '-MF', '@DEPFILE@',
>                                          '-Wall', '-Werror',
>                                          '-O0', '-g', '-fno-strict-aliasing',


