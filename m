Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3FE606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ezIMg9Fm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCVZVAaC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrcx-0007p6-0Y; Wed, 02 Dec 2026 16:12:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrci-0007lm-Dn
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:12:24 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrcc-0007lH-N9
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:12:18 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2Iu9i04019717
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:12:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 HSnyKKICQVhnLffUbYxGu/rnMbqMm9+yR+7x5EjLp9w=; b=ezIMg9FmeP+SNgHz
 KmJaRo+E/4yoJcWqKmMpOy9Br/04QbDvQ3QxL1UpM3ToNL2hnuvQzjkfGS8ezrHL
 Y1eUm4f+JRBDDpUjcZD+RsG6C1qoFAoLJU8oBj91mQO8vCgojLf3ilFZs8BlJr+o
 rz3keRLBF84jx3fVxuUTc3u9nlhZ1EJ/ZYQKjWSrgl5iF7buE8hc9vaN1AUl0i9v
 x9aRr46l3sy8PdRRtbH/m+NMbXgyp4gEHv4VYQSvE90+NKVo6I9qQXSxcfJvQVh8
 gRxdi+idlrF/rJjeL4tvwhoQUb5Sl/q13X4tSAx65hh/cr2ME3DMlHM5Vaq807Fk
 fde7/g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jam9ehtdr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:12:12 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a65fca25so13448860eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796245932; x=1796850732; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HSnyKKICQVhnLffUbYxGu/rnMbqMm9+yR+7x5EjLp9w=;
 b=cCVZVAaCpn1a2+Dp331ToAEr6EC5yuVkI1umNNA4ZZS63RCanBlU94P+jADUzAgo/f
 PRqa2cm98mLZhSLOmHQEcDggP3snrcvXd/npbAKAc0BiW4gmPWTUJ5OZd656YvZTfp2c
 D5pXxmAay7MhH40L8oygU/0aokbGHxaoAyLlFwB+hzq3i8BoT1pIozuv0Hlb6lU7h6VE
 uzQcz/GHtQTrQjhIxATYZGRDOvj1Zcz7OC4v9Hmiwxlq46e0hskHbbSG1NUDx41PS2sO
 E7rAGvM7VWz7ZOT0u8qUjlrifAIAZ2dXj0vBvcYH97a7jzYdYufARUbcZU8L4cQRwZuy
 VYMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245932; x=1796850732;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HSnyKKICQVhnLffUbYxGu/rnMbqMm9+yR+7x5EjLp9w=;
 b=mIpEE71vT8MUgKUi7aoHzbMKLQVRzKCRn+/6WxuxVCzQ3jzskm5YV6AOtANtAjx3oZ
 mXv6+8GKaXB6A1xDOuT6hOePUYvZTEvELp+bM74x/U1/hJ9vrc6bGYqxT0LhW41cofp6
 Ar9TMoAU+164SlnTW1MTLO9GVI6TTX1KaW1g1ftgmsZz3pzW/YxPDAZDUqIJ5f7fH91X
 94cNucnX2vcJzMYjTHVcWmbpsot6d33fiRVYYpkgL9p04OjOt8rHfyx/mcycvCz8QbZi
 VgMmlRNNz7pW+jk+AHFSISYAj2pdL0OsBccTFmFr+4tDmRqnnLQnNDLEM+kjXO8W9uWD
 CpUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG1cgpPGyUT5ggD+hV0QW+0tPNgimhg3WQyww0dHtpjby1pwV/ny9VRPNFiZv+TPnF9sRCthmQOZQAS@nongnu.org
X-Gm-Message-State: APuU4Z+7UAXT0O9mHx0vD41mGmoV8ZHgO5kM/ctQfPqlAfQJEWJE8FBj
 HgVpi9sEGJOAxC9MvqLZEwF/dGe0ZQC6Hh34JeVMeAbohhcm3YHaxZ5eLVyu2jqYHZUXtqBJNih
 ly37ZWmh67t6uQAELC0g/wFNG8W9isJjLH71rYh1ZymL+kBfRzbm6Ld2ClQ==
X-Gm-Gg: AZFdTZfTlbj8apgURG9RdIbEeaDq/OPFt2PTI3A8PORqB8xNouLTQ0Jgznvbz4f03E3
 AFqGgWgbE6wQOcbYUlMH6r8SesudvLGZdoU+isg70WoQVNmRSb2rh8kHVmqJzPFyb8KS4grEbW9
 G3AA9FU5AM96t7V/2Nk5VX5tKB0kSTTuPlZa86DJnLXLpKcNo/QB/+paW1YwpS313b0RpJHA5UR
 XcSqzrhVc6ccEYjI8nOuw9qKKhiNgmwFUOr4hoFMejxbQzl07f47/J264aRrQxecGpBwugB8/Xx
 ebIoPsQ6A5NyZslp2LfZQrn+NJ2TBB89YUnrTAyuqbuxn4LmWIzPZtz7q2lIHgVo8a8njnHU7Vj
 KAutCUyR6C08BIIOezHGTXlhLY/2rhr0xEVa9yt7JEYMB9+v/bkhbo05IoJduC2ENN0YuKvSIdM
 ZIZ15IolxComwcQbuJdDa57XzJRQTgrBHt+hqylhuIgQ==
X-Received: by 2002:a05:701b:2815:b0:1b5:22d1:1eb5 with SMTP id
 a92af1059eb24-1b55693615emr41422610c88.37.1796245931689; 
 Wed, 02 Dec 2026 13:12:11 -0800 (PST)
X-Received: by 2002:a05:701b:2815:b0:1b5:22d1:1eb5 with SMTP id
 a92af1059eb24-1b55693615emr41422560c88.37.1796245930875; 
 Wed, 02 Dec 2026 13:12:10 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55681301asm95678076c88.8.2026.12.02.13.12.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:12:10 -0800 (PST)
Message-ID: <35f2b44e-e531-447c-a5ef-d6bff75a146f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:12:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/6] scripts/tests: add regen-reference.sh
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
 <20261201113005.394788-3-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201113005.394788-3-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfX5c4qE6ym7ZKg
 s5vrdKXJ3E2L/Zx6B7/Plk05r3Tyfr6dqkTpfefWomC8ef5NFlAUCZ3JXriwO4KdMn4MgSNLRTd
 MOxswZ26vXQkJ1FN6/o/5vMVZJ244pI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NCBTYWx0ZWRfXw7Wnhsnv/tX1
 349VinrSFNikTax91TH+9jHJR6cz1Bbjgd3sFlJiUnPuKYiQt+l9MXsLkmff6vKn1ukPprjP3ta
 0TDuI4gFetMni6nmsuW9BX2zc52hk44oH7vGitWkJCwKlodh6UGBEJHAFKDHpi9beG7mGOtL9CL
 l3PNaa65dCJC0e4kK0LqSdtWnHlQntAmGOYAnYX7ZkI2ipg7XqLGgDY3W2Hz/HGQ49lAsvsqzaa
 zfA5oAuaKjjQr9Nw2HlmBk0ozVTryIqnYv2VNITrJ8uCCwSsmTzpg9Tklnp4RT2NiidM3TPXcGC
 TfHrr6KE1cR6LNZqQEpeNqayhOEkeo4q+v4LjbUOTSAHgsQo23quITqIibBGfL9sNwAH+T1RBiM
 T/7Rl4zNi6yXAaBf9pBaF0Ui5Nm7r33a+MIToqEjLCfVBcJNWXsd9IK3KW2g0PV5QAffm6jaSKE
 4ShKBLfbpi3f/Glrh9Q==
X-Proofpoint-GUID: K2Tw-d3AU1xMi3x4fcF_T7TwgRynSVw1
X-Proofpoint-ORIG-GUID: K2Tw-d3AU1xMi3x4fcF_T7TwgRynSVw1
X-Authority-Analysis: v=2.4 cv=NZdzRGD4 c=1 sm=1 tr=0 ts=6b1089ac cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=ce4E9WndWQDvi_UFWYwA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020084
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
> While we should verify references with real hardware we don't have
> hardware for all cases. Since the meson conversion we've made
> reference files mandatory so lets include a helper script to make
> things a bit easier to update.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> 
> ---
> v2
>   - moved the refs to the next patch
> ---
>  scripts/tests/regen-reference.sh | 87 ++++++++++++++++++++++++++++++++
>  1 file changed, 87 insertions(+)
>  create mode 100755 scripts/tests/regen-reference.sh
> 
> diff --git a/scripts/tests/regen-reference.sh b/scripts/tests/regen-reference.sh
> new file mode 100755
> index 00000000000..0600b56bef8
> --- /dev/null
> +++ b/scripts/tests/regen-reference.sh
> @@ -0,0 +1,87 @@
> +#!/bin/sh
> +#
> +# Regenerate TCG test reference files.
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +set -eu
> +
> +usage() {
> +    cat <<EOF
> +Usage: ./run $(basename "$0") [-n] <test-name-or-stub>
> +
> +Regenerate TCG reference (.ref) files for tests matching <test-name-or-stub>.
> +This script must be executed from inside a QEMU build directory using the './run' wrapper.
> +
> +Options:
> +  -n         Dry run (print commands without executing or overwriting files)
> +  -h         Show this help message
> +EOF
> +    exit "${1:-1}"
> +}
> +
> +DRY_RUN=0
> +
> +while getopts "nh" opt; do
> +    case "$opt" in
> +        n) DRY_RUN=1 ;;
> +        h) usage 0 ;;
> +        *) usage 1 ;;
> +    esac
> +done
> +shift $((OPTIND - 1))
> +
> +if [ $# -lt 1 ]; then
> +    usage 1
> +fi
> +
> +TEST_PATTERN="$1"
> +
> +# Must be run using the ./run wrapper which provides MESON_SOURCE_ROOT and MESON_BUILD_ROOT
> +if [ -z "${MESON_SOURCE_ROOT:-}" ] || [ -z "${MESON_BUILD_ROOT:-}" ]; then
> +    echo "Error: MESON_SOURCE_ROOT or MESON_BUILD_ROOT is not set." >&2
> +    echo "This script must be executed from inside a build directory using the './run' wrapper, e.g.:" >&2
> +    echo "  cd <build-dir> && ./run \$PWD/../scripts/tests/regen-reference.sh ${TEST_PATTERN}" >&2
> +    exit 1
> +fi
> +
> +SRC_ROOT="$MESON_SOURCE_ROOT"
> +BUILD_DIR="$MESON_BUILD_ROOT"
> +
> +# Ensure we are inside the build directory
> +if [ ! -f "build.ninja" ] || [ "$(pwd -P)" != "$(cd "$BUILD_DIR" && pwd -P)" ]; then
> +    echo "Error: This script must be executed from inside the build directory." >&2
> +    echo "Please cd into your build directory and run via './run'." >&2
> +    exit 1
> +fi
> +
> +echo "!!! Warning: about to regenerate with TCG !!!"
> +echo "You should verify the real hardware generates the same reference files where you can"
> +
> +# Query meson test list
> +TEST_LIST=$(meson test --suite tcg --list "*${TEST_PATTERN}*" | grep -v "plugin")
> +
> +while IFS= read -r line; do
> +    case "$line" in
> +        *" / "*)
> +            test_name="${line##* / }"
> +            case "$test_name" in
> +                *-linux-user-*)
> +                    arch="${test_name%%-linux-user-*}"
> +                    test_base="${test_name#*-linux-user-}"
> +
> +                    qemu_bin="./qemu-${arch}"
> +                    test_bin="tests/tcg/${test_name}.test"
> +                    ref_file="${SRC_ROOT}/tests/tcg/${arch}/${test_base}.ref"
> +
> +                    echo "${qemu_bin} ${test_bin} > ${ref_file}"
> +                    if [ "$DRY_RUN" -eq 0 ]; then
> +                        "${qemu_bin}" "${test_bin}" > "${ref_file}"
> +                    fi
> +                    ;;
> +            esac
> +            ;;
> +    esac
> +done <<EOF
> +$TEST_LIST
> +EOF

See original review here:
https://lore.kernel.org/qemu-devel/6dc1341f-5c1b-4e81-8ec4-a3c522f76980@oss.qualcomm.com/

