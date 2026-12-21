Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02A1606A693
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D81VOlqD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bmbsgcu0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfdgI-0005eC-SG; Mon, 21 Dec 2026 08:44:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdgB-0005dZ-UM
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 08:43:58 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdg6-0006im-Er
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 08:43:52 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBUwNH345442
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 13:43:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 f1YK0Hg/ekHZqAjw+cU6LgYgtA8VUBG4smoyujossbw=; b=D81VOlqDA9hzbUZq
 VHvg2dCTf1Ee2eYJf+Kw0UiDXBENYLpahELFs966X4+bXMXuTjDDRdpuWGvCN4e8
 np3kjYKHOrRGOwJpDOAFaIqzlbCTzEnk+RVRdklcxmCIKsGTWmeAGd06dr5fg48Y
 0oR5S9CbG/Z3y0BzyCNMIvmNZe2Pm6nK7U/SexMd4MQquHP0GNXVzwOKCuyyGFBD
 SLHPFaheBIvqv7KQa4BCO0isatC4eVD+XUCPEUaOuzuMqKQy7LZkaHxVxYzuBdy7
 2mRCsTr2ZTBzrAgiVQSUef5biaxt/1sQWJJeQx4o+1uHXQOOKskIQUPSgjaAEgek
 ZKh3oQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0hav-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 13:43:47 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92499e7d218so4856866d6.2
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 05:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797860626; x=1798465426; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=f1YK0Hg/ekHZqAjw+cU6LgYgtA8VUBG4smoyujossbw=;
 b=bmbsgcu037AbU43gK0/x5rOsz4Tzx33/2TZEwKg2BdOZsd2VOQDUVBZojIjCe4deu2
 e7kiehKCBTBruS8x1FDku7wDnawV69s8rVidA7cecwKn62ZI/pxmkJI/Q9b43AwpCb3p
 AXBkjqR0S9I2VFbzMUfgyCfZ5/NyCIebdxzE3bjl9alVS4wj+EXGrSp9EJA7whheSpdp
 nblk3bJONRWS+1jpu7Ee5SgPZKPmygJ/OxLlIKJwqqaKpcN05FY2RACrSqJmVt/KlxcA
 wma/PMpkuPQgxS9NZOF/dPlyFn0qdP7TpWx2QM3myu9xxk60xpYt1eh/86EoCfN9gP5f
 kyPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860626; x=1798465426;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f1YK0Hg/ekHZqAjw+cU6LgYgtA8VUBG4smoyujossbw=;
 b=yZAdACCjCqLFSGt8bpcDZFGJcst2V1oCChghaW7NQYmI8kQkqrcqvBwm2vOK0QPIz3
 0b5mjF/ZW8QBuyHUWw5jxnNJKXBVC7qLKPn+fuFQTvC8LFUXhFSdbyirxYHY+xyh8h/0
 jhizv3vfry/sBZJZtIxrp59wmJf9emKXV1WQSf7gqeEUkewl+HtPWS5ZXHFq2gydgpUS
 r40LRRlyatI63ZvcazY3i22MaVliZOw5fYWavdFVuxE1m8lvcOeiiJSuwcdAlbFeFBUF
 zwOQu6RYuLCQMIs74jo/KFFFAMz45KIV8KoU4G4vI/a26nmjwqaHChYSWwHvbGyJ2RjA
 TZkg==
X-Forwarded-Encrypted: i=1;
 AL+hErGeO9yF1/u78fsC1CFbS2XL9B+nx2kQ4saI2MinX0rHi1nckUtMU4otRX9WrDzdjmLryeZWwBGVC8yz@nongnu.org
X-Gm-Message-State: AB4q+uHptGE2pZZer9VIeOO2w2r6vnmmAFII4ttfXe2MPJfq4UmIrxjH
 WkxRlbhNDrm7/WFfoUGf/i6TUw7LqVIWL/wXHDchtkdhOeJyHzNCi8DDS2BDxixEFc9UadAMoVM
 G0fG8L3iHj5EXTFmkYDNCBF1uFdfR2r1EmgKtL7U8ishduCVx4VKQf0X9Mg==
X-Gm-Gg: AZFdTZfiCNxv6wkr6qzPhPQUbrtqEBQE1Gwdnj+zjf4CKSaVc+Xu1mU6YBkykxCWckJ
 6jfFAw/pY1z/+Mi/9xTPzDjO53eHJskTGQ3TiSCiRijdawBUwkzL0rCuM8i6vlvwejduGGR+y06
 HAgbJcc0z2AgTn7yYiBQD0r/hOoNEboLK0cmnN5Elxwhgu6E26wyzZQ9DdAgEyy6Y3qfzJ5fGu4
 8uVHFbCPjHsD5RgH0bDr8aqo+lAW8Iewy8bVXiKgvUZFcqFqLOZ41pOPKByeKE+t50hvLRfVRAK
 frI7FUICdZrnd1AixtGFXGcaSoUxsfjamqZFIUXM8nr+SxA24Adr7tLN5ruCsvbDTbf8RocWkfu
 qj9AS/WnynV3o3iyEJ2WM9snweoW0FH7kk/l4gp6QyzVU2YyIMAjbBLwgfBzUnukwpfgz9vCZkz
 oI8Et356lgD+i9LNcPog==
X-Received: by 2002:a05:6214:d4c:b0:924:8f56:4f6b with SMTP id
 6a1803df08f44-9248f5650a3mr55370906d6.50.1797860625545; 
 Mon, 21 Dec 2026 05:43:45 -0800 (PST)
X-Received: by 2002:a05:6214:d4c:b0:924:8f56:4f6b with SMTP id
 6a1803df08f44-9248f5650a3mr55370266d6.50.1797860624755; 
 Mon, 21 Dec 2026 05:43:44 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9247dfd3d7fsm44154746d6.2.2026.12.21.05.43.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:43:44 -0800 (PST)
Message-ID: <bc0c9bbd-cd9f-4260-b755-f041c3924241@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:43:41 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 2/4] hw/riscv: Add the SpacemiT MusePi Pro machine
To: Chunyao Li <2799485837@qq.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Paolo Bonzini <pbonzini@redhat.com>, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
 <tencent_3681C75DDA24079826BEA027C6937BD41308@qq.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <tencent_3681C75DDA24079826BEA027C6937BD41308@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX5wrW2XRY6l+s
 B7iXQLxZ1Vy/9Hw2hp+UTJfAfBaxCQk9dO/Z5rS4XGziNzMh2p7vvT3SVEkg5AFF98EGe/uTZfc
 kWZELtZl6eAssnDu8L4U+zTNEpmLnaH0QKOF+NGQubga/FwADbD1mlsOoD0BmapnTWbM+AxAqk8
 BOeczI59azIlkkTgAUGaLujV4OEwtes3PU42XQKYRC9aqWhUjslozIoSD4OFsDAd1K3DOqRX7al
 3Uv/tV7HE/m/nSa1jpE8yYgyLspI53SXqHvl93kedMI44JoqlOzRFJL1ZOmpzwJlarr56lYH5ns
 pzuhbkgivvp1kNiXsmxvxazMh71B8fPTq30V1yxOSlgJaB923Nr+nDwhIlhFqG+iirUM+rzPLOM
 +RBRbtlAHzmaNogYg0NZ+BaHI8RgT0a7oPiwEGpVkVX2B6fKCw7Ru3WNexULMqV43MII5kXKjRo
 EUMRHlRkB64LWU1dgFA==
X-Proofpoint-ORIG-GUID: GI5kGBp1owD8tuZDkpHK9iIFdedxJR7Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX/FG4IOGxshv+
 qFPIA4jSxGFM2Vsg6eCFOS7XL0JZijOQ59DAt4qBlZVDWLbFHBJPHxSY/fxWvzQkCrS6k8jCqf3
 enGSNPeEhis2E9l2/Z/qNPt3lnoStTo=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b292d14 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bDN84i_9AAAA:8 a=dZbOZ2KzAAAA:8 a=69wJf7TsAAAA:8 a=9vTwF9lN9F7cNDzaHyMA:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22 a=J2PsDwZO0S0EpbpLmD-j:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: GI5kGBp1owD8tuZDkpHK9iIFdedxJR7Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/18/2026 5:15 AM, Chunyao Li wrote:
> Model eight generic RV64 harts in two clusters of four on the
> SpacemiT K1 SoC. Implement the memory layout, PLIC, ACLINT and
> UART0 to support booting Linux with OpenSBI.
> 
> Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Chunyao Li <2799485837@qq.com>
> ---
>   MAINTAINERS                    |  10 +
>   hw/riscv/Kconfig               |  10 +
>   hw/riscv/meson.build           |   1 +
>   hw/riscv/spacemit-k1.c         | 643 +++++++++++++++++++++++++++++++++
>   include/hw/riscv/spacemit-k1.h |  52 +++
>   5 files changed, 716 insertions(+)
>   create mode 100644 hw/riscv/spacemit-k1.c
>   create mode 100644 include/hw/riscv/spacemit-k1.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ad9dfc4..160f8a7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1913,6 +1913,16 @@ F: include/hw/riscv/cv1800b.h
>   F: tests/functional/riscv64/test_milkv_duo.py
>   F: tests/qtest/milkv-duo-test.c
>   
> +SpacemiT MusePi Pro
> +M: Chunyao Li <2799485837@qq.com>
> +L: qemu-riscv@nongnu.org
> +S: Maintained
> +F: docs/system/riscv/spacemit-k1.rst
> +F: hw/riscv/spacemit-k1.c
> +F: include/hw/riscv/spacemit-k1.h
> +F: tests/functional/riscv64/test_spacemit_k1.py
> +F: tests/qtest/spacemit-k1-test.c
> +
>   RX Machines
>   -----------
>   rx-gdbsim
> diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
> index 807fcaa..dd77d25 100644


[ ...]




> +static void musepi_pro_machine_init(MachineState *machine)
> +{
> +    MusePiProMachineState *s = MUSEPI_PRO_MACHINE(machine);
> +    const MemMapEntry *low_dram =
> +        &musepi_pro_memmap[MUSEPI_PRO_DEV_LOW_DRAM];
> +    const MemMapEntry *sram = &spacemit_k1_memmap[K1_DEV_SRAM];
> +    RISCVBootInfo boot_info;
> +    hwaddr firmware_load_addr = 0;
> +    hwaddr firmware_end_addr;
> +    hwaddr fdt_load_addr = 0;
> +    uint64_t kernel_entry = 0;
> +    Error *local_err = NULL;
> +
> +    if (!musepi_pro_validate_machine(machine)) {
> +        exit(EXIT_FAILURE);
> +    }
> +
> +    musepi_pro_map_memory(s);
> +    if (!qdev_realize(DEVICE(&s->soc), NULL, &local_err)) {
> +        error_report_err(local_err);
> +        exit(EXIT_FAILURE);
> +    }
> +
> +    riscv_boot_info_init_discontig_mem(
> +        &boot_info, &s->soc.cpus[0], low_dram->base, low_dram->size);
> +
> +    if (machine->dtb) {
> +        machine->fdt = load_device_tree(machine->dtb, &s->fdt_size);
> +        if (!machine->fdt) {
> +            error_report("failed to load MusePi Pro device tree");
> +            exit(EXIT_FAILURE);
> +        }
> +        if (!musepi_pro_validate_fdt(s, &local_err)) {
> +            error_report_err(local_err);
> +            exit(EXIT_FAILURE);
> +        }
> +    } else if (machine->kernel_filename || !machine->firmware ||
> +               strcmp(machine->firmware, "none")) {
> +        error_report("musepi-pro firmware and Linux boot require -dtb");
> +        exit(EXIT_FAILURE);
> +    }

This code right here means that the board requires either a -dtb or a -kernel.
That's fine, but boards need to be bootable for QMP/HMP introspection tests using
the 'qtest' driver (detectable with qtest_enabled()).

With this current logic 'make check' fails with this error:

  2/473 qtest+qtest-riscv64+slow - qemu:qtest-riscv64/qom-test  ERROR  0.38s   killed by signal 6 SIGABRT
  3/473 qtest+qtest-riscv64+slow - qemu:qtest-riscv64/test-hmp  ERROR  0.37s   killed by signal 6 SIGABRT

# starting QEMU: exec ./qemu-system-riscv64 -qtest unix:/tmp/qtest-3681839.sock -qtest-log /dev/null
-chardev socket,path=/tmp/qtest-3681839.qmp,id=char0 -object monitor-qmp,id=qmp0,chardev=char0
-display none -audio none -run-with exit-with-parent=on -S -M musepi-pro  -accel qtest
----------------------------------- stderr -----------------------------------
qemu-system-riscv64: musepi-pro firmware and Linux boot require -dtb


Other boards, i.e. boston-aia.c, there's a special qtest handling:

     if (machine->firmware) {
             (...)
     } else if (machine->kernel_filename) {
             (...)
     } else if (!qtest_enabled()) {
         error_report("Please provide either a -kernel or -bios argument");
         exit(1);
     }


If you want to keep the existing '-dtb' restriction you'll have to make an exception
for qtest, similar to the one above, to allow those qmp/hmp tests to pass.  They don't
care about a bootable firmware/kernel, they just want to run the QEMU process and execute
qemu monitor commands on it.  It is ok make the board "boot nothing".


Thanks,
Daniel





> +
> +    firmware_end_addr = riscv_find_and_load_firmware(
> +        machine, &boot_info, riscv_default_firmware_name(&s->soc.cpus[0]),
> +        &firmware_load_addr, NULL);
> +    if (firmware_end_addr > low_dram->base + low_dram->size ||
> +        firmware_end_addr < firmware_load_addr) {
> +        error_report("MusePi Pro firmware must fit in the low 2 GiB RAM bank");
> +        exit(EXIT_FAILURE);
> +    }
> +
> +    if (machine->kernel_filename) {
> +        if (machine->firmware && !strcmp(machine->firmware, "none")) {
> +            error_report("musepi-pro Linux boot requires OpenSBI firmware");
> +            exit(EXIT_FAILURE);
> +        }
> +        riscv_load_kernel(machine, &boot_info,
> +                          MAX(riscv_calc_kernel_start_addr(&boot_info,
> +                                                           firmware_end_addr),
> +                              low_dram->base),
> +                          true, NULL);
> +        if (boot_info.image_low_addr < firmware_end_addr ||
> +            boot_info.image_high_addr > low_dram->base + low_dram->size ||
> +            boot_info.image_high_addr < boot_info.image_low_addr) {
> +            error_report("MusePi Pro Linux image overlaps firmware or "
> +                         "does not fit in the low RAM bank");
> +            exit(EXIT_FAILURE);
> +        }
> +        if (boot_info.initrd_size &&
> +            (boot_info.initrd_start < boot_info.image_high_addr ||
> +             boot_info.initrd_start + boot_info.initrd_size >
> +                 low_dram->base + low_dram->size ||
> +             boot_info.initrd_start + boot_info.initrd_size <
> +                 boot_info.initrd_start)) {
> +            error_report("MusePi Pro initrd overlaps the Linux image or "
> +                         "does not fit in the low RAM bank");
> +            exit(EXIT_FAILURE);
> +        }
> +        kernel_entry = boot_info.image_low_addr;
> +    }
> +
> +    if (machine->fdt) {
> +        fdt_load_addr = riscv_compute_fdt_addr(
> +            low_dram->base, low_dram->size, machine, &boot_info);
> +        if (fdt_load_addr + fdt_totalsize(machine->fdt) >
> +                low_dram->base + low_dram->size) {
> +            error_report("MusePi Pro DTB does not fit in the low RAM bank");
> +            exit(EXIT_FAILURE);
> +        }
> +        if ((boot_info.kernel_size &&
> +             boot_info.image_high_addr > fdt_load_addr) ||
> +            (boot_info.initrd_size &&
> +             boot_info.initrd_start + boot_info.initrd_size >
> +                 fdt_load_addr)) {
> +            error_report("MusePi Pro DTB overlaps the Linux image or initrd");
> +            exit(EXIT_FAILURE);
> +        }
> +        riscv_load_fdt(fdt_load_addr, machine->fdt);
> +    }
> +
> +    riscv_setup_rom_reset_vec(machine, &s->soc.cpus[0], firmware_load_addr,
> +                              sram->base, sram->size,
> +                              kernel_entry, fdt_load_addr);
> +}
> +
> +static void musepi_pro_machine_instance_init(Object *obj)
> +{
> +    MusePiProMachineState *s = MUSEPI_PRO_MACHINE(obj);
> +    MachineState *machine = MACHINE(obj);
> +
> +    object_initialize_child(obj, "soc", &s->soc, TYPE_SPACEMIT_K1_SOC);
> +    machine->smp.cpus = SPACEMIT_K1_NUM_HARTS;
> +    machine->smp.max_cpus = SPACEMIT_K1_NUM_HARTS;
> +    machine->smp.sockets = 1;
> +    machine->smp.clusters = SPACEMIT_K1_NUM_CLUSTERS;
> +    machine->smp.cores = SPACEMIT_K1_HARTS_PER_CLUSTER;
> +    machine->smp.threads = 1;
> +}
> +
> +static void spacemit_k1_soc_instance_init(Object *obj)
> +{
> +    SpacemitK1SoCState *s = SPACEMIT_K1_SOC(obj);
> +    unsigned int cluster;
> +
> +    for (cluster = 0; cluster < SPACEMIT_K1_NUM_CLUSTERS; cluster++) {
> +        g_autofree char *cluster_name = g_strdup_printf("cluster%u", cluster);
> +
> +        object_initialize_child(obj, cluster_name, &s->clusters[cluster],
> +                                TYPE_CPU_CLUSTER);
> +        object_initialize_child(OBJECT(&s->clusters[cluster]), "cpus",
> +                                &s->cpus[cluster], TYPE_RISCV_HART_ARRAY);
> +        qdev_prop_set_uint32(DEVICE(&s->clusters[cluster]), "cluster-id",
> +                             cluster);
> +        qdev_prop_set_uint32(DEVICE(&s->cpus[cluster]), "num-harts",
> +                             SPACEMIT_K1_HARTS_PER_CLUSTER);
> +        qdev_prop_set_uint32(DEVICE(&s->cpus[cluster]), "hartid-base",
> +                             cluster * SPACEMIT_K1_HARTS_PER_CLUSTER);
> +        qdev_prop_set_uint64(DEVICE(&s->cpus[cluster]), "resetvec",
> +                             spacemit_k1_memmap[K1_DEV_SRAM].base);
> +    }
> +}
> +
> +static void musepi_pro_machine_class_init(ObjectClass *oc, const void *data)
> +{
> +    MachineClass *mc = MACHINE_CLASS(oc);
> +    static const char *const valid_cpu_types[] = {
> +        TYPE_RISCV_CPU_BASE64,
> +        NULL,
> +    };
> +
> +    mc->desc = "SpacemiT MusePi Pro (K1 Linux boot subset)";
> +    mc->init = musepi_pro_machine_init;
> +    mc->min_cpus = SPACEMIT_K1_NUM_HARTS;
> +    mc->max_cpus = SPACEMIT_K1_NUM_HARTS;
> +    mc->default_cpus = SPACEMIT_K1_NUM_HARTS;
> +    mc->default_cpu_type = TYPE_RISCV_CPU_BASE64;
> +    mc->valid_cpu_types = valid_cpu_types;
> +    mc->default_ram_size = MUSEPI_PRO_DEFAULT_RAM_SIZE;
> +    mc->default_ram_id = "musepi-pro.ram";
> +    mc->smp_props.clusters_supported = true;
> +}
> +
> +static const TypeInfo musepi_pro_machine_type = {
> +    .name = TYPE_MUSEPI_PRO_MACHINE,
> +    .parent = TYPE_MACHINE,
> +    .instance_size = sizeof(MusePiProMachineState),
> +    .instance_init = musepi_pro_machine_instance_init,
> +    .class_init = musepi_pro_machine_class_init,
> +};
> +
> +static void spacemit_k1_soc_class_init(ObjectClass *oc, const void *data)
> +{
> +    DeviceClass *dc = DEVICE_CLASS(oc);
> +
> +    dc->realize = spacemit_k1_soc_realize;
> +    dc->user_creatable = false;
> +}
> +
> +static const TypeInfo spacemit_k1_soc_type = {
> +    .name = TYPE_SPACEMIT_K1_SOC,
> +    .parent = TYPE_DEVICE,
> +    .instance_size = sizeof(SpacemitK1SoCState),
> +    .instance_init = spacemit_k1_soc_instance_init,
> +    .class_init = spacemit_k1_soc_class_init,
> +};
> +
> +static void musepi_pro_machine_register_types(void)
> +{
> +    type_register_static(&spacemit_k1_soc_type);
> +    type_register_static(&musepi_pro_machine_type);
> +}
> +
> +type_init(musepi_pro_machine_register_types)
> diff --git a/include/hw/riscv/spacemit-k1.h b/include/hw/riscv/spacemit-k1.h
> new file mode 100644
> index 0000000..4d1b82b
> --- /dev/null
> +++ b/include/hw/riscv/spacemit-k1.h
> @@ -0,0 +1,52 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/*
> + * SpacemiT K1 SoC
> + */
> +
> +#ifndef HW_SPACEMIT_K1_H
> +#define HW_SPACEMIT_K1_H
> +
> +#include "exec/hwaddr.h"
> +#include "hw/char/serial-mm.h"
> +#include "hw/core/boards.h"
> +#include "hw/cpu/cluster.h"
> +#include "hw/riscv/riscv_hart.h"
> +#include "system/memory.h"
> +
> +#define SPACEMIT_K1_NUM_CLUSTERS       2
> +#define SPACEMIT_K1_HARTS_PER_CLUSTER  4
> +#define SPACEMIT_K1_NUM_HARTS          8
> +
> +#define SPACEMIT_K1_TIMEBASE_FREQ       24000000
> +#define SPACEMIT_K1_PLIC_NUM_SOURCES    160
> +#define SPACEMIT_K1_PLIC_NUM_PRIORITIES 7
> +#define SPACEMIT_K1_UART0_IRQ           42
> +#define SPACEMIT_K1_UART0_CLOCK_FREQ    1843200
> +
> +enum {
> +    K1_DEV_SRAM,
> +    K1_DEV_UART0,
> +    K1_DEV_PLIC,
> +    K1_DEV_CLINT,
> +    K1_DEV_NUM,
> +};
> +
> +extern const MemMapEntry spacemit_k1_memmap[K1_DEV_NUM];
> +
> +#define TYPE_SPACEMIT_K1_SOC "spacemit.k1.soc"
> +OBJECT_DECLARE_SIMPLE_TYPE(SpacemitK1SoCState, SPACEMIT_K1_SOC)
> +
> +struct SpacemitK1SoCState {
> +    DeviceState parent_obj;
> +
> +    CPUClusterState clusters[SPACEMIT_K1_NUM_CLUSTERS];
> +    RISCVHartArrayState cpus[SPACEMIT_K1_NUM_CLUSTERS];
> +    MemoryRegion sram;
> +    MemoryRegion uart0_mem;
> +    DeviceState *plic;
> +    DeviceState *swi;
> +    DeviceState *mtimer;
> +    SerialMM *uart0;
> +};
> +
> +#endif


