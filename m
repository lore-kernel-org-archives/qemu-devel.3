Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D53606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gXgp+y1n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JypyDdQS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfdTz-0003nB-51; Mon, 21 Dec 2026 08:31:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdTp-0003l0-Sh
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 08:31:11 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.barboza@oss.qualcomm.com>)
 id 1xfdTn-0004nZ-Ma
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 08:31:09 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLBVAWb3464478
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 13:31:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 d1gvhAXPIz5nhxpq6RYxFRceRSvsEpCRdFbDNqE5rKk=; b=gXgp+y1nCWSQ7LAY
 LJZ/Hh3Ythl86BpsDI9jI3kd8K2EmrwCEUTmXuijc80cbNM7tDchvS+kNFe1yMln
 geVjNMsIVIg4+N6PbFOzhSTf3YqbzBGG7R2/xJ9lcVi7IfUrYL5rGodrdfH7iJPv
 0esqqk5/QiYo6CezjWc+C3XteoNHVaQ6WZvBgnVEZqihM9O1pxeQvUg8QkQ22xTY
 t0lABpJ/SnewLXnm0DdnmP+F9xyj8ZyiPMwgHKOAzdrRwyNGYqvdqnq3AqSQvg8b
 S2su5CfZ5zmJbEv2adrzPXeXMV7tpuEZR4QYPgSdjm1EtTbvcMnE/W4++Dp4nxU0
 uB271A==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyge2y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 13:31:02 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92495b86a6cso10103506d6.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 05:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797859862; x=1798464662; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=d1gvhAXPIz5nhxpq6RYxFRceRSvsEpCRdFbDNqE5rKk=;
 b=JypyDdQSvvwosAzoM+qStU8v89J2fEx9Leu0RUfE/oh3LyJo+uqFDa+5pfSqKDL9WK
 mxsKqODSc+70OuFrPtIeLarh2oy6XGT2L1C4mFWWJeLJDlLfCnpVxP1nD2cOa92wOat8
 vuHhghuyzvX+QGefn1YtUYyxm/QEjWDIk+VES5N5KVoOIP8WPXtfS/1DGgKhPimCUIlz
 sl9CZlBzLBJK0r+Kr17X/qudtGQCptfmQh1FlEwAtl4MlDxdrio7+rmUNKqNIWsUPQqt
 k7xD7/cUSAPd6tW3ttzX1diHX1tFIsHU6UfRHsZ+deF2Smrd9vcFiLfMEsa8I5C7g3M3
 ZKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797859862; x=1798464662;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d1gvhAXPIz5nhxpq6RYxFRceRSvsEpCRdFbDNqE5rKk=;
 b=cDCfpoUqX1Ct7Ondi1nbFIM3U6L37jFOD0h0OLESGxNVkB5+yQfAgr8R5177yRk9vS
 xx5t3/BrfGbX4QALx2DJwDG6QsVvL7GEPelW7sOuV72YbmHzM2EgNRhR5R7Ny93+bi6H
 wE5oT7Rc2A04IBGD2T5QmGOyo3NlFCds/fzq7NkVcBI8Ooejl1rQuHD/GvSvemmuX9gY
 Ri+uEetC2JWQ6kdkRYmNBcB7J6GRzdtboWwPQoFQPOIfRgNQasxsrXl9Hdf3LFhnikQq
 JPw9ehnykz2El+LBfbT+K21zwp8GrOLs5SoERvFtaeM4HebQLMVs9BZllkEA9dVgtgmv
 u97w==
X-Forwarded-Encrypted: i=1;
 AL+hErGrDekS8EcJhgdlk8BkDXDVMhWcY5F80RL/M7zC6Nf0BkJGKHvyaji87lxRdRHJBfWb29Q/ttuEsJ8Y@nongnu.org
X-Gm-Message-State: AB4q+uEShCLHNoDkhQ3xTbD4JPaqvxSldignbHvUUt8AbluQh4nSrN1Q
 JZMMgJGmS6mqWbnTMpPwr3xqr98Fx07AQb5tXlPyFi9ERvQ7KxnOWTo7IURybL79hnTbRn+R3pp
 QyzpqzKYv84iVzJRihF7fsjqBqkrNJjYemtaZMdFHC2xxqk7Vh8rHUHUjKQ==
X-Gm-Gg: AZFdTZd3wzdBDmOSQcuExYFsKPrOQfcPAoWxcLYnCm14X3t6HO5lTY2MWb42ljrIR8C
 eGfAZGqWTPsO2QkupD02rFRj8cKsEqE58Cx+gsJ+h4IFTTCawGF5TotO2cPddH/1SAPz+Fj4i0F
 k9FQdh/1+F0YddHGC0V8PJHvZzNeHHDDIctx3JFM63fu4SYhOZPl8oBffirh3UxlKVnPKuV9Rtn
 ajsiiUDIiGCTTSJZ1w3kBDylPSZANFAUOMnpsevlPYnONkgXGI24BPFYan05ZzJd1Nva4q9rZ/j
 0/1jAnlH4a6FYN/YYvrAKXY6N9boSp17uXYaPljNDOus1sQbvuCXK8M6H/LafKkY0hoq5YWXXvE
 yphPhn9jXwAMej0MKZpdbJ5kfGKW91wTkGFdaI0KtQn0sSw6e8JOfZgWDXIDOKR0vx5WIsYRkpZ
 DTGscSFJ4zGYeSGDDqWw==
X-Received: by 2002:a05:622a:a581:b0:536:6047:5223 with SMTP id
 d75a77b69052e-5606a715552mr113422561cf.49.1797859862145; 
 Mon, 21 Dec 2026 05:31:02 -0800 (PST)
X-Received: by 2002:a05:622a:a581:b0:536:6047:5223 with SMTP id
 d75a77b69052e-5606a715552mr113421761cf.49.1797859861499; 
 Mon, 21 Dec 2026 05:31:01 -0800 (PST)
Received: from [192.168.68.102] ([191.8.109.223])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5607c73cae7sm32857091cf.20.2026.12.21.05.30.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:31:00 -0800 (PST)
Message-ID: <d02055ae-73f4-4644-a984-8f0136e69f58@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:30:57 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND 1/4] docs/system/riscv: Document the SpacemiT
 MusePi Pro board
To: Chunyao Li <2799485837@qq.com>, qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>
References: <tencent_B775D716C91AE6BE2FF489F12412F57D2006@qq.com>
 <tencent_7C984DBE7927FC93D3D4AC81645D77242908@qq.com>
From: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <tencent_7C984DBE7927FC93D3D4AC81645D77242908@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX18LQK3j+RpKq
 rGR6eQBuR01/6BJK7J6iSmJrTZvoYMTY+76iha12xVTnAK9VgiEUQRRnSNSgfE3I7ks7kP+AqET
 xJpj5FkRc6sITv+jb7L/BMVf42wkIeE=
X-Proofpoint-GUID: eqIIl69bmXjw1dzvVZnPpG8tsCWKsreR
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b292a17 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=qIIKOz99e4yQwZhHQXdaRw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=hwM_GrIuAAAA:20 a=bDN84i_9AAAA:8 a=dZbOZ2KzAAAA:8 a=PS1KP5_OGGjPByz_234A:9
 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22 a=J2PsDwZO0S0EpbpLmD-j:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX3Lovxn4UkPhL
 398blfDb4x83jPqYdrT0YsJpoDue+Fg1NRSs4c+MuczG+apb6H7XoP4lLEqyOGlZdPGfeeDu3HB
 MLZOnF1t5gzGhghTIhMbq5jnUe5YeWl4+RTAwVqouBFFGrxbZttGq9T0qj6DTSK88KOPfsVin7A
 LXC5dHArVoDGA+K9sfVTTHZoVegtJ9l5LrR7frwY44+NbqmQOvsEArF+TYcxbF9De9g6iDaUoMM
 2z/USKkAgXSAq+ZJFvHyUZ05UYZ0XwZjkwmfhnQj3CzxOVMHb5aTybnA3pUVxKJTY/jC/E1+AAT
 6Ch1cC3x1KKZCsWoE0KmIIvlbG2Fu6gPhhpIJGoYqnAntWzOeezEz9PdDSl2k3neXXGBiDFTP3N
 fUTCaWPLekY2MignMQutT3TwJCPXb/ssk4JwpM08w8pEQsiJezp33dxaPqqkPbtYd42FGibPdDs
 wCRMP5RECkbeeuABhNQ==
X-Proofpoint-ORIG-GUID: eqIIl69bmXjw1dzvVZnPpG8tsCWKsreR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=daniel.barboza@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 5:15 AM, Chunyao Li wrote:
> Describe the supported hardware, memory layout and limitations
> of the MusePi Pro machine. Explain how to boot Linux using
> OpenSBI and an external device tree.
> 
> Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
> Signed-off-by: Chunyao Li <2799485837@qq.com>
> ---

LGTM but I suggest moving this patch to be applied after the machine is added,
e.g. patch 4/4.  Otherwise we're adding a documentation for a board that, at this
point, does not exist.


Thanks,
Daniel

>   docs/system/riscv/spacemit-k1.rst | 84 +++++++++++++++++++++++++++++++
>   docs/system/target-riscv.rst      |  1 +
>   2 files changed, 85 insertions(+)
>   create mode 100644 docs/system/riscv/spacemit-k1.rst
> 
> diff --git a/docs/system/riscv/spacemit-k1.rst b/docs/system/riscv/spacemit-k1.rst
> new file mode 100644
> index 0000000..59ce9a6
> --- /dev/null
> +++ b/docs/system/riscv/spacemit-k1.rst
> @@ -0,0 +1,84 @@
> +.. SPDX-License-Identifier: GPL-2.0-or-later
> +
> +SpacemiT MusePi Pro board (``musepi-pro``)
> +==========================================
> +
> +The ``musepi-pro`` machine models the Linux-visible subset of the SpacemiT K1
> +SoC used on the MusePi Pro board.  It provides eight generic RV64 harts in two
> +clusters of four.  It does not model the X60-specific ISA extensions or the
> +board's complete peripheral set.
> +
> +Supported devices
> +-----------------
> +
> +The current model provides:
> +
> +* Eight generic RV64 harts in a fixed 1-socket, 2-cluster, 4-core topology;
> +* 8 GiB of RAM by default, or 16 GiB with ``-m 16G``; the first 2 GiB starts
> +  at ``0x0`` and the remaining RAM starts at ``0x100000000``;
> +* 256 KiB of on-chip SRAM at ``0xc0800000`` for the reset vector;
> +* A SiFive-compatible PLIC at ``0xe0000000`` with 159 interrupt sources;
> +* An ACLINT software interrupt and machine timer block at ``0xe4000000`` with
> +  a 24 MHz timebase; and
> +* The 32-bit-access 8250-compatible UART0 at ``0xd4017000`` on interrupt 42.
> +
> +The model expects a QEMU-specific MusePi Pro device tree describing the
> +modeled devices.  QEMU validates the CPU, PLIC, CLINT and UART descriptions,
> +updates the CPU ISA properties to match its CPU model, and sets the memory
> +node to match the selected RAM size.  UART0 is described as ``ns16550a``
> +with a 1.8432 MHz clock, matching the QEMU UART baud base.
> +
> +Boot options
> +------------
> +
> +Firmware and Linux boot require an external QEMU-specific MusePi Pro DTB.
> +The DTB must describe the eight K1 harts and the PLIC, CLINT, and UART0 at the
> +addresses listed above.  The default RAM size and eight-hart topology should
> +be used; the only supported RAM override is ``-m 16G``.
> +
> +.. code-block:: bash
> +
> +   $ qemu-system-riscv64 \
> +       -machine musepi-pro \
> +       -bios /path/to/opensbi-fw.bin \
> +       -kernel /path/to/Image \
> +       -initrd /path/to/initramfs.cpio \
> +       -dtb /path/to/k1-musepi-pro-qemu.dtb \
> +       -append "console=ttyS0,115200 earlycon=uart8250,mmio32,0xd4017000,115200" \
> +       -nographic
> +
> +When using OpenSBI ``fw_dynamic.bin``, provide a next-stage image with
> +``-kernel``.  Without one, the next-stage entry address is zero, inside the
> +M-mode firmware region, and OpenSBI rejects the handoff.
> +
> +The model starts firmware at the low RAM bank and places the reset vector in
> +SRAM.  The current `OpenSBI generic defconfig
> +<https://github.com/riscv-software-src/opensbi/blob/master/platform/generic/configs/defconfig>`_
> +enables both the K1 and K3 platform overrides.  The K1 override matches the
> +DTB's ``spacemit,k1`` compatible and accesses K1-specific CSRs, CCI registers,
> +and cluster boot-vector registers.  The `SpacemiT HSM driver
> +<https://github.com/riscv-software-src/opensbi/blob/master/lib/utils/hsm/fdt_hsm_spacemit.c>`_
> +also accesses private CPU wake and idle registers.  This machine does not
> +implement those interfaces.
> +
> +For this QEMU model, build generic OpenSBI with
> +``PLATFORM_SPACEMIT_K1``, ``PLATFORM_SPACEMIT_K3``, and
> +``FDT_HSM_SPACEMIT`` disabled.  This leaves OpenSBI's generic hart-start path
> +to use IPIs for harts already running in firmware.  This path has booted
> +Linux 7.3.7 with eight harts and a serial console on ``musepi-pro``.
> +
> +An alternative tested firmware is built from the SpacemiT OpenSBI K1 branch
> +at commit ``fe3b1fbb9a216d23a70988ee516ee60771417a7e`` using a generic
> +configuration.  That source also needs QEMU-specific guards around private
> +CSR and cache operations in common code; disabling the platform options
> +alone is insufficient.  The guarded firmware is intended for this QEMU
> +model and has booted Linux with eight harts and an interactive serial shell.
> +
> +Limitations
> +-----------
> +
> +This is an early model intended for platform and firmware development.  It
> +does not model the K1 boot ROM, DDR training, private CPU extensions, cluster
> +wake-up registers, K1 clock and reset controllers, or peripherals beyond
> +PLIC, CLINT/ACLINT, UART0, RAM, and SRAM.  The generic OpenSBI configuration
> +described above is required for this boot path.
> diff --git a/docs/system/target-riscv.rst b/docs/system/target-riscv.rst
> index cc0ef4b..4bd4e66 100644
> --- a/docs/system/target-riscv.rst
> +++ b/docs/system/target-riscv.rst
> @@ -74,6 +74,7 @@ undocumented; you can get a complete list by running
>      riscv/riscv-server-ref
>      riscv/shakti-c
>      riscv/sifive_u
> +   riscv/spacemit-k1
>      riscv/tt_atlantis
>      riscv/virt
>      riscv/xiangshan-kunminghu


