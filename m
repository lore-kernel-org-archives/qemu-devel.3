Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ED5606A31F
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DAnbSuoc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CYjxGXfi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaY1f-0001VD-0k; Mon, 07 Dec 2026 07:41:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1W-0001Th-Qy
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:40:54 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaY1S-0006xo-Ao
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 07:40:54 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AsJpD2889375
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 12:40:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=lIS1YPkJcSTjcVhTwDCYGf
 4x2BpmKDKO1ulLhOwbJ00=; b=DAnbSuocaj8xEo3Q2m//Gf7EHxkOMQHSsFkZ4m
 kXRS0ljd9KZ4ctmpdM0fA4KcFhySGUPMwX87jj2fJEmv7Y3ciNn/FtW6hTfQJGQZ
 Gb2joM9pmyH++8xuZSg/W+gO+WD0ghnGjF4DKSrs/KfCCYQXzCCUhI1F5G5H/YW4
 9DbeqUd/4pTX7fHl9VQAlk+0Y0GgFS46/uEwK1/ovE2J5ZuuHlrLRZoFb6d7cACN
 ZDkm7G5Y2+b7dd6qnZw/QZEfPNYIPANEHmg9r3pRn+RYu92Q1deGy8+gtEbJ6wdu
 KXrlIh6pkVA1/tzcRu34k45kcOXib1Z8KGh1kdmFwpOwhumw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf40cb0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 12:40:45 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-9a0f249286fso42339241.1
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796647245; x=1797252045; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lIS1YPkJcSTjcVhTwDCYGf4x2BpmKDKO1ulLhOwbJ00=;
 b=CYjxGXfijOAZ67MWPFa42hADkqY2bRwMVdj+vCWVazoJEK7ozgiyVZz1ZJZZe2V+Uy
 SzmNtmC4vw4/6CYMEPCBJI2QQ6pgnKlM+0ZOL/fIqXIDh17RLpzjSeTsQIQiB6DAdd5w
 SB1yzHtor6TSsuRoqz7sTpZarm4vY1c3Nuves8vKdJBwH1cTDLDvcEwo8dA+Ndz0hgKO
 SwEE11HfjNsrzN9GGC2AuU4zJINtCm7xAlzfaNp5VV7377dE8amylcoo9GA0VcDjXIbx
 Pxk7s3t+PuSHX8wDxNKerRWn23jXV9Fv7ATqKSGwlfMcVkX8Oyu6JzqwPzGu9OPRRh9l
 uiLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796647245; x=1797252045;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lIS1YPkJcSTjcVhTwDCYGf4x2BpmKDKO1ulLhOwbJ00=;
 b=Y6htzWIS7V7SKCB06erzN96OCoIJ0gj1Tqk+ohN808tQzeSvz6p1dwmSN5+PFJ3H59
 oLflPxLE/EGUSXj+JFIXonkmUEQf++Jf2hz8RWyRkjs/7l4FyW1E3l5bpEyStSohGC7T
 MStGmL52Rxk3hIDeMrv97rw35aJ7BISczzf2kIEcO42uCmgtiqPi/8yO/OX9bV9MFTxF
 SYkuVd/yJDRXiINWcw67hdj+X6LB4NUq+RgWFfGuPuw0YPPMdtkwutaA9LHFohZbuycE
 HQD7uHdkDud210dmaFEtjYY+J0v+nOHSXHpYyF5d40e5Gj2XVawSn0FAjf5O+LJdTP0Q
 /jIQ==
X-Gm-Message-State: AB4q+uGHw4byVVt8dUKDmZqEdE2qDJiTZMqaHTc7ROtOTA97SMlfgqrH
 8sJQDaiYT9yOmbU0b3BmMQfIMMwP+fH0BILB6RP2k2sVbZIWMfCAJtf/TnvuoZvfqhF9BMdBJeq
 Y38WjuP45NII9rBy2huibzfmGRJ9q1E4ICyhSWizr/nFUZi2EKUEexQqmuvHQphKDWA==
X-Gm-Gg: AZFdTZcHaDdyT+NKtNIT7DzHyq2eueb4syKtsw5gPFbk2cU3viJxiKjUGWCRb8uEsvF
 dJGvMDPy40rbP5WzWckbkitr3Y4zBX70R2UjZLfk1AZOVjIn81ZNq1LkuxMNd6lOuKSHzE04E2h
 JZ1mNDzbucY1RzpjYxsALRyr301CBjQvZKI7XZAotM3mRIOK9dhN9WRp/iSdxOlpGZHgOBk3QwN
 g9RlONvUGXzekPeWia7txObGrdbOyCb0xDMxSCn24om7aBqsr7vqCUj+H1ijmHf9q5SCzpJmg/7
 JFWKm5nj+mpJvpaxDZ7Q3BO5E/f5Idte7i088smJ2WN4hWq7CJcGhGcKo5OVdjfW8v9t/LRmo4K
 HlYXnP3oOC6c5NOgVWPiO+/WREWGqgP5EgS6YAlJ6NmzUcGLk1zEzd2gdugCfIWQrGSzst2ID64
 8vEcz5fmazjGzGIQ==
X-Received: by 2002:a05:6102:5047:b0:7da:dbbb:2e3a with SMTP id
 ada2fe7eead31-7daec7bafe6mr8008772137.17.1796647244822; 
 Mon, 07 Dec 2026 04:40:44 -0800 (PST)
X-Received: by 2002:a05:6102:5047:b0:7da:dbbb:2e3a with SMTP id
 ada2fe7eead31-7daec7bafe6mr8008758137.17.1796647244323; 
 Mon, 07 Dec 2026 04:40:44 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ac3sm22690729f8f.13.2026.12.07.04.40.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 04:40:43 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/7] accel/tcg: Use AES rounds in tb_hash_func() when the host
 has them
Date: Mon,  7 Dec 2026 13:40:34 +0100
Message-ID: <20261207124042.12364-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: CT1XQzkr1_4xLCLFyBmdpZp-MOBIgYwP
X-Proofpoint-GUID: CT1XQzkr1_4xLCLFyBmdpZp-MOBIgYwP
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16a94d cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=aVJTkXQlAAAA:20 a=ql7EtqY9fmRzR34LsfYA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
 a=cvBusfyB2V15izCimMoJ:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX5MNGoKVViaZL
 y9XBaLvYqtXbE+ZPqP5jwPbjac+e4JdTjhjPGQMZaBTMoi87JI57S28P4nheYFwHEoGnW6uCqWF
 IY3kd9tXFMQrZzgJgCp76jdmI5u0KRA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX8coAPJ4vmrdC
 dN/WbABsPySC8cyMUnRWd1YfkVQRezuKqoACpuxDJdM7xSN9zfDltWSbRpANPSJltf4UXFFpqgy
 aZTzDggtoQLwVZk21Xgp9aB4nbTb3p8R5t+mq5L4c08kXERmvC1mje729d7LPMQ8cre6+wkBbTB
 OdAmeCcaN2WiGo54ItLWCl6ZclL4BSgLi19UMyNK+K7DEdk/W7pYIu4qFnbuNM6tdqA+XT/rDE4
 oB+AmQAe9He483lBeF2wuspoQZbuGmCZAopiPmd/nA5hsNgTzZ9xlBVfFyAw8vDPdgPHQ0unnql
 /A50GZC+ahD7hbGc4sQncZ/eIkSoP7ZRH1r0jrkUwXk7ZWNa3+iuRSgUsNCXg0WeJAHePpvzI7O
 579rL6OD8rh5Yw3XU8S1eDxOWkfhtiNbKsbZsWojaNymAKllpjzOXFrak7fvKs6dIKksD5SOGhI
 okKegEjAS5i8G2WTsFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070040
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement Richard suggestion from [1].

A lane layout like Go aeshash.c [2] was tried and gave no
latency gain and lower throughput.

AI used for testing / benchmarking.

[1] https://lore.kernel.org/qemu-devel/80de6667-a072-4b98-9654-546c4d6b494f@linaro.org/
[2] https://raw.githubusercontent.com/golang/gofrontend/0fe7a277c5d22265a73a4d216bd5d81799634453/libgo/runtime/aeshash.c

Philippe Mathieu-Daudé (7):
  accel/tcg: Update stale TranslationBlock::jmp_lock comment
  accel/tcg: Widen TranslationBlock::flags to 64 bits
  accel/tcg: Rename tb_hash_func() cf_mask parameter to cflags
  accel/tcg: Move the xxhash TB hash to tb-hash-func.h
  tests/bench: Add tb-hash-bench
  accel/tcg: Hash upper TB flags separately in tb_hash_func()
  accel/tcg: Use AES rounds in tb_hash_func() when the host has them

 MAINTAINERS                      |   1 +
 accel/tcg/tb-hash-func.h         |  53 +++++++++
 accel/tcg/tb-hash.h              |   9 +-
 include/accel/tcg/tb-cpu-state.h |   2 +-
 include/exec/translation-block.h |   8 +-
 accel/tcg/cpu-exec.c             |   2 +-
 tests/bench/tb-hash-bench.c      | 182 +++++++++++++++++++++++++++++++
 tests/bench/meson.build          |   5 +
 8 files changed, 255 insertions(+), 7 deletions(-)
 create mode 100644 accel/tcg/tb-hash-func.h
 create mode 100644 tests/bench/tb-hash-bench.c

-- 
2.55.0


