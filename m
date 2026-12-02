Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD986606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 20:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HjrkU75Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KHlnqfEZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrNr-0004vJ-E4; Wed, 02 Dec 2026 15:56:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrNn-0004ul-TR
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:56:56 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrNl-0006lY-Ir
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 15:56:55 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2Kj2EX1248613
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 20:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4kLobuzdoNOeHMCbbYFSLYI3LotT9xPAUa63YZqK3ak=; b=HjrkU75QHWseV1Wk
 huwRcv1MszsDAsf/kvXKNIpjdQ8TG7FX1082rwwLECif8AsILeBgH3OrSrKrTGlW
 6OfR+NZznMllhPPmUSoV1PLAV3HbcEl85OGEhzUgG9AFn3Y7FaDycSqcLA9hPZma
 lqWsCB1gMPkIDfMvUJKkJ/loLbyCC/Q96071ynkNsJckwlqVUiRp4VYcCVT/GhCk
 MgGNF3Ume9VCmUAqbjZk40P2fZi1iijMQs3k6kg/5FiehjWdGDh1U+7TLhI4Ogej
 W4cAkvHdq5yWgwr5Hq6eLwmyZCNsggNLpec1O5tzVEyA0j1ZYuJ0X98M+zu362Au
 JsvHdA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a2815-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 20:56:50 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3854627c1c8so17543156eec.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 12:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796245010; x=1796849810; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4kLobuzdoNOeHMCbbYFSLYI3LotT9xPAUa63YZqK3ak=;
 b=KHlnqfEZuj58kJRAurpzGy7ty944GGlSFHJAv55C57ueeupzogJAvXtbDeHDYKYUhP
 tWmemjM5WuOVVLJx9KMW91FJYSxVlQzuaMC6h4qIFgnEZsKQXkVmarhNsQ9nYNYNxbTp
 IbiMc9hNxv/wF1R5lsohvsF5c6pNtEf0vO10kJ3TNlPqGem2nWOH66mljpZTXMW7PlOi
 Qxl51kd3rlwVMC/it3jbE/Or0MqZgTOBiCpWOg4pRoKYON1mCHTVY6BTuXmjP5LNQJL/
 /wTKEIAqWaLPSVHkCcKMxRfqsxq68fxNr/fBlIYRr6WxAN9oGchcdpxcsyP0CINmNO3n
 k9MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245010; x=1796849810;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4kLobuzdoNOeHMCbbYFSLYI3LotT9xPAUa63YZqK3ak=;
 b=Preo94baqPHl8ufN0v7P36bRccOESdj+tnxWXcBzlcbSLm894Nla7aq1amyOEEaKxu
 X3+slqnOHvVJeOIvUyHKmX/uap3IFFLwJ94baA+6t4/mnOaM5dmXnALoI5RQ1rDLn1L3
 Ta+HPmIocDtQpSszqLG7hZJDao+30zAz0mWyC8RJ26CR9WYXEVkbS6jbj7Rm0yqTVM48
 rUINxLhAfUXo3Ummy7y85wblOnBI1cOtzbHrckrErQwTxno1yuGuqPDxo434ze/dw4C5
 yVCAEGV8vEYhstkSvcyJ72h7B+hPhMXfyJRJ1xzGFGQOANoDgxuD/WI6WAsit7TRyubb
 8agQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGGPWbdx61KxCM5B5tijItspPXu6PAzejVDT6IdzrD/fzQakCjcEEmLAX12Y7YxRV/Tua1v48dILJDG@nongnu.org
X-Gm-Message-State: APuU4Z+rO8m2O+JxARaHxuKCqpiwfhj4fciQ5LOpXkvHFVmVQfq3RQ9V
 6nKkjVdKszNiUDAafSy0GhQYJUzHd3+bly6TveFg7vABaUWo6ncOXYqyvxyaO7IXGr+APwYetzG
 h8ef0no85b4E3FqYqe7WmiWeeYy5E0Pdhy7XKArkEtgguO7WjdGU6T8JYtA==
X-Gm-Gg: AZFdTZf4XZzCKxVtsF4Zty5mx4+tTnbtJpf9RKDWfGUL6Cu35CS2apEY2NnzFLCyvdb
 oyHvo7+PLC68oX3Q0HJKuYVzXMT1WaXxgMG2LZ9cHmMdVTuepy8sCB1r7ylZHXich7M96vAvTNy
 rXGPFsq/2LLJI5dHYAB1QT/HMQm7zI55gBu20yMr2WEspkP6oTnACStwbXWvxDFT1oJ9w7eOzwu
 CVJmQQsXoF6fUBJYaFMaS9U5sRjtiInR/0q9B04goD901c/JN8zu4bz/9qCWVkNeDnmmvgEFGRP
 g5oJMCsSN95ujNsFAEOcGcHxbrxzTUSLq5V9ozO4VxciTSt2hj1AD93tmFXpEw8X0aZKywst9tf
 Z5Fn7bg3E/JbhtuHkqdon41nWfMI0IbOwRPctQlabkf7VgINqbMW8GaxzeMWGdXJUgO939Pgbvi
 i1oJd8DyRmm21BKx3fBE1egXpmfYzxGWoYIhjOhlAnFQ==
X-Received: by 2002:a05:7300:f403:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-386fbc1a083mr14202796eec.33.1796245010195; 
 Wed, 02 Dec 2026 12:56:50 -0800 (PST)
X-Received: by 2002:a05:7300:f403:b0:386:fbc1:95ca with SMTP id
 5a478bee46e88-386fbc1a083mr14202770eec.33.1796245009469; 
 Wed, 02 Dec 2026 12:56:49 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386992b404bsm103761949eec.1.2026.12.02.12.56.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 12:56:48 -0800 (PST)
Message-ID: <a32405f0-d878-42ac-b328-d70b0b1a69fa@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:56:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] linux-user: retry ignored ELF load hints for PIE
 executables
To: Artemii Mashanov <ralerrdirsardx@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, laurent@vivier.eu, deller@gmx.de,
 peter.maydell@linaro.org, alex.bennee@linaro.org
References: <20261130225027.115785-1-ralerrdirsardx@gmail.com>
 <20261202135444.34994-1-ralerrdirsardx@gmail.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202135444.34994-1-ralerrdirsardx@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: mTDlqK1xflOLOPQMcdcpDcIuI3Edb5BD
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b108613 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=p0WdMEafAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=oKFzJACDaJ2mjCjG1_UA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4MyBTYWx0ZWRfX3JBxGmt6an8n
 56/+g01FFcOP2jnw4t38r6FAKOE0acin6vfP0uV++bozkm+dqIE3kSq5O26keN/BO8Hg6xzxE5H
 4oNTYtizuyeZsZTgqZv4GpPpenlX+Cv6HaFUaSF6QAfAzBQvX3QaBMtIWOS6MjoswHMj9v3zLea
 g2ZzV3iOTLnQV7T6dtSv35itixOiAKBn3ZSekHKXBe8cwLq/auZdkmSxW25I9YzrVvCsSO9b055
 gVBOu6/CW6Kfdm8ioRZFCWgJg0YOyPGdEkILNYUAj0cBBzSP9bYXdA4DjKnYL9uoiUX+RlFldJY
 cJF54Xgr/gmqLg6718XtaRLcPxyeBiOw2+UViSWIkYjY4aSe7kpNAYZ2+9cK3DspHH3zD/jgCKb
 xVHiXi1rDSMtT2T+KT7t0w7eUAA8Y23vqWzSGdN7tmXtLy3caLqmoTu/c/RrJeZW56+bvq5Phgt
 wbHRWEgOPn4Ti9EKzcQ==
X-Proofpoint-GUID: mTDlqK1xflOLOPQMcdcpDcIuI3Edb5BD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4MyBTYWx0ZWRfX5YivP6S6ylrA
 h4saRVE8N5FcmGLlVrrcqoOWMvWetRyvIPYNdEKYGnUrVmWVHdYlOsyWl6d1hZIuWlz5jBIt/lG
 JZTWSAqicVmVhwJEoOtMsC6ic39/mAU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020083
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 5:54 AM, Artemii Mashanov wrote:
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
>  linux-user/elfload.c          | 24 +++++++++++++++++-------
>  tests/tcg/aarch64/brk-pie.c   | 28 ++++++++++++++++++++++++++++
>  tests/tcg/aarch64/meson.build |  1 +
>  tests/tcg/meson.build         |  8 +++++---
>  4 files changed, 51 insertions(+), 10 deletions(-)
>  create mode 100644 tests/tcg/aarch64/brk-pie.c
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
> diff --git a/tests/tcg/aarch64/brk-pie.c b/tests/tcg/aarch64/brk-pie.c
> new file mode 100644
> index 0000000..a3736ad
> --- /dev/null
> +++ b/tests/tcg/aarch64/brk-pie.c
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
> diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
> index 2033356..a9a21c5 100644
> --- a/tests/tcg/aarch64/meson.build
> +++ b/tests/tcg/aarch64/meson.build
> @@ -8,6 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
>  # Base architecture tests
>  tests += {
>    '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
> +  'brk-pie.c': {'pie': true},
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
>

It looks good to me.

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Tested-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Tested the added test (with/without the code change), and also all our
CI is passing with it.

@Helge: does it sound good to you?

Regards,
Pierrick

