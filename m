Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E21606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 21:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKj9oVrV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4vU7bfY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc7mZ-000505-GA; Fri, 11 Dec 2026 16:04:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7mF-0004w9-6L
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 16:03:42 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xc7mD-0002J8-2Z
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 16:03:38 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK77GH3882794
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 21:03:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XfhwWZA3GUInLGhxBqh8gAlNrivoG05EMVSQKkiZNuI=; b=lKj9oVrVmsYi3gc4
 heam312IOpW+cjugC2+K5cEPJTYJTg7KgSdaRPthlLvij67EKeMmR8E6F81f/exa
 N9GGdECBGYQbgg2oCPIwKolp612nyDrZVP3z3WWY6vXtSl5Q6d2FZ978rBoPsqUw
 PZJpM+Sq2VGBbBfduDxdiCJHEUtzh4FEi8Xo0ocZ1mB7eqLXH9f8O2KfBLneZEg7
 845c5xQSsSUV68WjFzFPlFUkFWwpD1Ii1cmRq3LBWyplayQVn6Y2KrvysavSpeIK
 9xRVXt8KSaYENXQMqRxy4quuVo2pCxrtumvbyEVyrY3CXLYqqfE65LWi5MBsrAx2
 SIUQmA==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp098mbh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 21:03:35 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-679b648598bso2110074d50.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797023014; x=1797627814; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XfhwWZA3GUInLGhxBqh8gAlNrivoG05EMVSQKkiZNuI=;
 b=C4vU7bfYN410BT1j/NZMi3hyLITAG5DbRIitC9USBiu8668+wbP24gbIE2j6qg04BG
 knniW6ZpbJwi1jxBKmqea1zlMZMKXPZHk6P1UonYaIea0H/kOt2XAryiXVgw+1i6C6qG
 EB45Ozzp+iAiDI6qeR/mWsfCmfx1qdcrLVnUsbuNgIJ9PcLPkBJYdNmImKwfGztY7ibv
 yJM4uHjbDhTSAUys0tMvhpbbnbOvxlHqqdZbkji8Wi5sSkdV2uuvA+8aH6s77cOL22qI
 v+HUTrbwE4n2iQ6Y7xl6VuJ3RSYdLBht/BTeskZ1kEyNGMplKXzsc28qcOTYjmuAuK7e
 hkiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797023014; x=1797627814;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XfhwWZA3GUInLGhxBqh8gAlNrivoG05EMVSQKkiZNuI=;
 b=OxrW84vnX3Ky91KIJkJd3TY1vllGuggEXVU9IUIweHHY/WfW8P7284qBt9KryeoEQn
 hWni7t8U/T0nhyhOB/H0Llj+/nveXDgVviSspcZvmgWmBrAgWhPpbCLDvQeH4gZVZBLe
 +Gp+NRUmXsgpq+S8dTqUbxY9G/KoOpVJKUXFG4JvFRdqRJ9pOKlQFvX/XUXt3mmfmqHk
 hHDtqtYpLFVif3hEXJGHpVZ2pschX2W6LwrEQBBGhHanlJb5jEtbIl2Si7AMkEL9axE3
 GAO8d5g9RLioDiKflggVgegy0MhIpz0JikqiWD54EKRscxgQKY+gtVdi3M6kqNFEE2aU
 tp9g==
X-Forwarded-Encrypted: i=1;
 AL+hErHU6v5xpZnpcMFViOmhOSvKc9/vn4WDTIy1ungfAz4cK0E+5muEpfdeFFefgRmU5VbBoBU8vBu9EwZV@nongnu.org
X-Gm-Message-State: AB4q+uGVdYEl0KosiLz7U+EtomOUfYpBHCoHoGjmXfJilq0T+deT4jdx
 MS3cJAUFwnoX746/nyVCYb1H8Sq+A5CuK/bs+fMqIJqgBxln6P23h4XDBkIMF5QTnKvzLlrHvwz
 lAFWrWj9CFBs6LZHIt0brDsbIPaIZBxltG662FxJF/rcuPsHFAhSMqPzpDg==
X-Gm-Gg: AZFdTZcxywN7qGvEYSheY2b0+9QKCHUNkmumyNI2iHL/IH0YCRzULywSCHTY9bdUqrH
 NRRyiexoXfP7CGJ9X30b/XPMiYQRbOmqo6yngaamLAF3sk8a3V78pZlb+c/5+8U6cU/IvifnkXW
 uwSOD8mzKLvEHDgq1cWMgwSliIVR2QgEFOOVqvTVBlOB9R2QRN2PY1rLlJUFHcoq8licOHsi9GL
 q2cIGzu+vajzvfd18YBtLXD7zrq3A1lMyBGy8z4RXEiu5yNGhzXh71kUt1uHVxQOxSPpIPY3bxd
 5HCht7nU1WGs6fMNvrbFoP2w6p7JHsP7WilfNLJSw39slpCzLm9YV99TsJ+gYPyWIB4tp6TuqgB
 EoawpEak479bCjKcI79Lk59MH4OIqupapI/b8aKv+M2faxsymVLTEDOQzFitqSxmg5M0Dp3DNl9
 J+LfzVWOScLQ==
X-Received: by 2002:a05:690e:1c1a:b0:67d:b472:88b0 with SMTP id
 956f58d0204a3-68050144ec8mr2337074d50.86.1797023013976; 
 Fri, 11 Dec 2026 13:03:33 -0800 (PST)
X-Received: by 2002:a05:690e:1c1a:b0:67d:b472:88b0 with SMTP id
 956f58d0204a3-68050144ec8mr2337047d50.86.1797023013455; 
 Fri, 11 Dec 2026 13:03:33 -0800 (PST)
Received: from [192.168.68.101] ([152.234.122.120])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-68050af3802sm1796681d50.12.2026.12.11.13.03.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 13:03:32 -0800 (PST)
Message-ID: <bafa103d-13ca-4117-9206-b96eaca1669d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 18:03:29 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/6] target/riscv: Keep the guest fault address zero
 for G-stage PMA errors
To: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, chao.liu@processmission.com
References: <cover.1797002765.git.zhiwei_liu@linux.alibaba.com>
 <f8341da73a9783c88c6788642f48d1c858b46f73.1797002765.git.zhiwei_liu@linux.alibaba.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <f8341da73a9783c88c6788642f48d1c858b46f73.1797002765.git.zhiwei_liu@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: katvwwlp9v2eDntrN_uDO6MkjqN4d9pY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfX/PYkRr9Ul60/
 j3y+zpEi53HGZMrQ9nFDGJ2E16gGzuf+0HnMl7GTogZluqdBix09JtKJtWlK564UW4WA8wEF8h3
 TyoAPOAfQASOBJQut/k7kQki7Olzwn7IHl6wQLCTOvxp+hliU04Xxwy281vqcySPK6/h6qke/M+
 +s/qN3bENZuINa39NQKRkqTX/cirhjYvgVOD28hTHz30rfre7xtJsXP7ftQIQfaFRSiljouBPTh
 7kpEBRX6tv7xffYWo8xg7zBXCMSi9WiIqMjD00gzW+wG8OwnMf6u47nMkvOoLWavYd1CauzynFu
 iggrL92+pChvktDH7a9J6a7pQVNcIYyVQD2hEVXHYP++HJE5COwZZguy9Iy/agOCR3bMsvHFY4O
 0LgQ7HEv9esWDPw/E0XHy0nvrJc9pxV8hSh56fdaZXNhWn6rCuIggQBn1//Qf05kgMZfzfzqHk3
 SununmZOMwVPoAAHT9A==
X-Proofpoint-GUID: katvwwlp9v2eDntrN_uDO6MkjqN4d9pY
X-Authority-Analysis: v=2.4 cv=bsrZl0ai c=1 sm=1 tr=0 ts=6b1c6527 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=swK/HRN2wW4+tyxzpb2Cew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=SRrdq9N9AAAA:8 a=6XeE52OUF5Egdugy894A:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4MyBTYWx0ZWRfX5cEBNg+6ob29
 wKd+vCwOTNoJvIUkHNw9g0makAhSeavt4lEh50RFO8rV3rnKADt95ECaPpBC+U9JKQZc2zCERXo
 tYDLgjVztpwp2W/nm48r31U/3If2FGQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110083
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -14
X-Spam_score: -1.5
X-Spam_bar: -
X-Spam_report: (-1.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 12:56 PM, LIU Zhiwei wrote:
> In the direct G-stage path, a failed physical PTE read returns
> TRANSLATE_PMA_FAIL. TLB fill already classifies it as an access fault.
> However, the code that fills guest_phys_fault_addr excludes only
> TRANSLATE_PMP_FAIL. It therefore records a guest-physical address for
> a PMA access fault. The trap receives the right cause but an incorrect
> nonzero htval or mtval2, suggesting a guest-page-fault address.
> 
> Commit 8e090ecfa9e5 ("target/riscv/cpu_helper.c: add PMA access fault")
> added the PMA result and access-fault classification. The direct
> G-stage fault-address condition was not updated to match it.
> 
> Use is_physical_access_fault() in that condition so PMP and PMA errors
> both skip the guest address assignment. TLB fill clears the field on
> entry, so skipping the assignment leaves it zero through trap delivery.
> Real G-stage translation failures still record their guest address.
> The PMA detection rules and access-fault cause selection do not change.
> 
> The next commit tests this branch with VS-stage translation set to Bare
> and an inaccessible G-stage root. This bypasses the recursive VS PTE
> paths and isolates the fault-address problem from the earlier fixes.
> 
> Signed-off-by: LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
> ---

As we discussed in this patch:

[PATCH 06/12] target/riscv: do not set guest_phys_addr_fault outside of get_physical_address()

This 'else' clause is, in my opinion, bogus.  env->guest_phys_fault_addr should be
set by the get_physical_address() call that precedes it, and we should not touch it
in this 'else' path.  I ended up removing the whole 'else' path in the end.

With that change accepted we won't need this path because the problem would be
solved.  But I would keep patch 6/6 as an additional testcase.


Thanks,
Daniel



>   target/riscv/tcg/cpu_helper.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
> index 548879ee6a..0755582402 100644
> --- a/target/riscv/tcg/cpu_helper.c
> +++ b/target/riscv/tcg/cpu_helper.c
> @@ -1854,7 +1854,7 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
>                    * level exception
>                    */
>                   first_stage_error = false;
> -                if (ret != TRANSLATE_PMP_FAIL) {
> +                if (!is_physical_access_fault(ret)) {
>                       env->guest_phys_fault_addr = (im_address |
>                                                     (address &
>                                                      (TARGET_PAGE_SIZE - 1))) >> 2;


