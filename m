Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBC5606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7G9pQOd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KxBfL+Wu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY84z-0001F0-3k; Mon, 30 Nov 2026 15:34:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY84w-0001E3-ST
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:34:27 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY84t-0005Sf-0a
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 15:34:26 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQDn5486582
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:34:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 q24Phj0GWHpSZjUhO6iKVcXLmoRgiIVRx4j9lCa5JvQ=; b=C7G9pQOdd7ZUIUoS
 5Z04BsnUZC8r4htGidU+sEMJuDluxHmedMDEI+FoyyVQ46zXAr1F8iUN3Ue+sDD6
 uvmBTF60amhSq7CNN1zZQ8/Ckf2dq2dUk5K831J5NehsGYKDLFI6WPlHkYNCvPCY
 K3Nc/cXg1vR9MwBpn6PwdCy1wJJj9S6nZRd/kpy14xIVSBrjxdIy11RVbFD7FwYy
 jj755VxO71EMZLj4Nu5WqRXhgrKhSWTj2eAvUMKUGH2WCzb0Cj2R6JB04BiASrQK
 TRBnNQFg1MenjN5CTuymgPONNVoVuzCoKbHyUxcAJX6BDa/12w1dNnrIk0W75HhM
 iIIcgg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyja04-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 20:34:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a0f79047so12040144eec.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 12:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070860; x=1796675660; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=q24Phj0GWHpSZjUhO6iKVcXLmoRgiIVRx4j9lCa5JvQ=;
 b=KxBfL+WuEGiTdPfvE4U1vLm1d5epxlDLNjGDLgHdOhnwTZOWOo+p5aKg+j0HJ1sTs8
 MG81mQXB9OJ2olE39U969+7Uyh38dZAFIbVDOWIae0i3VGgHyV0CFlqzdg9aj9ecLbrD
 SRCfMxNT2WxsTX/+7biP0JJqbUxmJaV+vtB91QKURUMdFgcvCN4yA2ye89934qWj3GAx
 A0UucFXcglcJR4iXLIxGbZ+E8rCnK9p+UK/QokveAH25J0CmeXskrXGOtDAM3NjFWaID
 MzaT8FC6eqqa5zEU7OxdQ1BsgOftU1uMhv3LJoX/G0dy3J2UjOcH8Wa8TrJMBdSFt1zv
 dFzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070860; x=1796675660;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q24Phj0GWHpSZjUhO6iKVcXLmoRgiIVRx4j9lCa5JvQ=;
 b=SUNzFMHj1xSDkl+NJCbZGwbFt6zJFDmAda0LS2LkK7o/fiqnCUFhK7gpfU45j2KCJY
 779idzyZ1bvvQ3y0pgyQPh7msmcQrc8linTQbh+IG3UXamgUWMUOpYNQfV1RlSTUISvL
 VqaO4oC/excb6zv+ytK4infWdntS9pnJMlfDxAFT68eby7AJCxSQkTRSDYuVcMXJcK9b
 l5xESk4YZkwwiiKZekKt1jINbrKndu5A5Pize9MY7yPy3OzEmXdiTNzRut0xqokGYl4E
 5Dp3kyWXAfrjKPTwjWtz8TyeYLJA44VR2knSQXQidg3SsIX4IilGu6jWkYSGlJA7yw6j
 52hw==
X-Forwarded-Encrypted: i=1;
 AL+hErHCJxEa7mVpwbWnRLXw9XDYjFWleNMP4ElxjJvg0p4dew9OFHvoc9V9No9QMNcMVuLwvOmz7ye4O5qq@nongnu.org
X-Gm-Message-State: APuU4Z8QYjiXze1kBw/4Lldq0eXgw+B9Ej0iHfCasyBVLXJvkizTLPwQ
 vBT5YwaPX4SNi7VoNmsTBO6J3fJDXAegkwD7PdqDy6zNsmEuVXXX23/taEWbOzji6rcuB/2Mee3
 FUvXWdIuAGwfWKSJISg/cyAl/qSKBAORZ8gCKW3j+iJcF2HhUZCDdF7WzUg==
X-Gm-Gg: AZFdTZfCqWd7cTc5zww4SJswXZZB6+raWXeNlKcyHvSnLJhMUzuX5dD3vo5WpmOmwVz
 ImpzCaLbJTZ0jqsoN0Dm8mOco3B+A8CLYMRO/14SODjQhtNuN+UCausb4bDJuzHJZOAlkLvCucW
 PfRFX5xzgOsenuM5BOi5N5QGMX1mrKu4I7OryK2p6Div0IL7kIIWpSnH/c1dtCVVqf3ZBTST3tj
 Z5/ut728lEQ0tn9RX5K7adYhCrNOlKaITq3ldCwmcFSQJGARKI5/suKzLuaFQweFEGTMRvVwA51
 IF/C/Qq8B2LMiDBEj19RGdGBhRpETmpLNLUI8NMdO5lX8QfQSIVokl6lLzv9oS48Zp6QYXAeJ4J
 XrcFmz+TQks2hDIO5wSwc7S55Ej39h5pEl7EyNSP4j0FUIkAtoYNOdYGDk9cO9eXGaOC0Ioanr5
 0oQCdMqOnoOHL/L0awLuHY7R/LcS199SM+vyjRpzqro54=
X-Received: by 2002:a05:7300:ac82:b0:385:4b9:18f2 with SMTP id
 5a478bee46e88-3857093f077mr49602515eec.21.1796070859902; 
 Mon, 30 Nov 2026 12:34:19 -0800 (PST)
X-Received: by 2002:a05:7300:ac82:b0:385:4b9:18f2 with SMTP id
 5a478bee46e88-3857093f077mr49602455eec.21.1796070859188; 
 Mon, 30 Nov 2026 12:34:19 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm114596751eec.26.2026.11.30.12.34.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:34:18 -0800 (PST)
Message-ID: <6dc1341f-5c1b-4e81-8ec4-a3c522f76980@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:16 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] scripts/tests: add regen-reference.sh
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
 <20261130201623.159433-3-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-3-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX55GRjGVD9AyP
 MbK9HEZooJ21GdWqIingQETeHGskCqNPuVJE4zoPO4GOYIvfCwMCWDV+X0xaGhia3C9AxfgNzWT
 VMeTqoMs9glaP7CdKNcAmQOpBG3NpU5Qr+DNWR+qw/8KGZujMbVj7GtrNStti/AywB+5dpcCZ7z
 ycKn/z0sVelpeciiggYpKswkVx6jSFRq6LVkqQSlTtuPgkqFa78O9uQq2rWH6RwOcN7rCQg1q42
 uPsmhDEp2Nl6hPi417Z+Us8rosnH91nVONM99X3z497KV+GiphK3moj6p2rapjDLb+IohlS2VJ2
 g0uxn9dlHJfU/tiYAZ85RJUvc9ycJimRiA12gUHOQ2ZY5vL2VTMnNU1kCppJssqGMwNhYmp5IqU
 yGeHfIPUFgXldRFFaVd+/cg9IdchpWGOLE318Z7vTsvwTK/KEIDi9LomKfSvQ36Eg80P03uo/re
 UuLQs26wBSQowjTIwvA==
X-Proofpoint-ORIG-GUID: T3W6DlBB1buKhMNlxG-IdcjKfAiSo0Cy
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0dddcc cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=KmATSGYdu4qzK8C9ON8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX8e60fg4ZXbeI
 jgGQLVwHV2ViV0/NuymRngLoOp1I3mvW3Dra6fXcchmBpNCwSoFa0J4zaqoJGka9AQh77HF6tWD
 GS4vBSd+AQwz1TZMVcflFK6GGxfrXok=
X-Proofpoint-GUID: T3W6DlBB1buKhMNlxG-IdcjKfAiSo0Cy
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
> While we should verify references with real hardware we don't have
> hardware for all cases. Since the meson conversion we've made
> reference files mandatory so lets include a helper script to make
> things a bit easier to update.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  scripts/tests/regen-reference.sh   | 87 ++++++++++++++++++++++++++++++
>  tests/tcg/mips64/float_madds.ref   | 64 ++++++++++++++++++++++
>  tests/tcg/mips64el/float_madds.ref | 64 ++++++++++++++++++++++
>  tests/tcg/mipsel/float_madds.ref   | 64 ++++++++++++++++++++++
>  tests/tcg/or1k/float_madds.ref     | 16 ++++++
>  tests/tcg/ppc64/float_madds.ref    | 64 ++++++++++++++++++++++
>  tests/tcg/riscv64/float_madds.ref  | 64 ++++++++++++++++++++++

Seems like refs update belong to next commit.

>  7 files changed, 423 insertions(+)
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
Good idea.

Let's make it simpler:
- rename it regen-float-references.sh
- no arguments (always cover all the tests available)
- always rebuild by default (ninja tcg-tests) to make sure everything is
up to date

This way it's bulletproof and impossible to miss anything.

Regards,
Pierrick

