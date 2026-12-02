Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ABE606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=feYRYG/b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jrFvlNHt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsF9-0005pH-0A; Wed, 02 Dec 2026 16:52:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsF4-0005mm-6m
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:51:58 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsF2-0001y7-Ea
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:51:57 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGpGi1574778
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 l4QdUjlTBGt6XJ3GS6ryn0AJStcsyFmmlDw5mhgAAXw=; b=feYRYG/bFg6zBM7t
 42bAfLPbV/1aGggl1LKK8Z1bdV9Dc5XlXzWx+hSHNM+N6lgCMs0IKWsg3nv2KvuG
 swMZ9CQzZeK6+Z6wF+8czKglbgoJs7JEnsuCLoggnml5whNd18GQ0JTmDRUu6LZZ
 UUnoAdZy1IwUSvFRMhW6u7v5+Qkl3KkOB7o32E6fK1ftLMW034AY86LBNWBKRYBK
 4woGC2d01mw/Luf7HgBrl6L5g7MQ04onpbMHBpMLyPjXGW8IrzSrPrlk67VYy8cm
 At3FTo+QNu7Hql3JtgzjdpIX6JT1NZpKAiuDcGPx4fhJfm586p7ciFZESGUPKgWW
 zhctoA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y29k6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:51:55 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-154e9d2d94fso5256741c88.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796248314; x=1796853114; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=l4QdUjlTBGt6XJ3GS6ryn0AJStcsyFmmlDw5mhgAAXw=;
 b=jrFvlNHtWvYjMh7nkHAGW/+4tClzWJbLykprj2FGBIeGEIpB6VCucnwE6iEDYMC81B
 fr/CLgtfXKvueMIvAvj/swA20eRlSqOV1CjSvH5lPtDt8Upc/btXv5tr7nkT7K0UiCg8
 G4ZQSN91T3Spo3Ku5tVMO5upcW/uIkcmhvCokEgLRYiccdYoHkvs5NplpVF3JUXaCzKi
 1u1Z7x0/vAZszmII657xuMRlmY2AHNiPpsMNkDb03ZxSOTlwSzmtFlf/295iqhZKUDvq
 ytk7hp71ZVJCrCkVDdSe59Jm9VVgeWVf9KAKcYKT8XVCpdFe3We3QLfMtf7tImN7ma0/
 v+Wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796248314; x=1796853114;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=l4QdUjlTBGt6XJ3GS6ryn0AJStcsyFmmlDw5mhgAAXw=;
 b=Sphi35Sk5teoOw6DeouqO+KmDC++PjPmD98d8L+Rm66wWcqmnN1upXRwNo1D8wbVnr
 TcJFA/sUEJKpksgCYiO4bhoX8sNTdNy0zyedWQiOACrphEds0QJge15q8I3twzG8oGr+
 w/ADNjB+UzwaacI3vg01oOjJ1J/B8hdUOaKPo/zATrGHJtCFvppkGqUDTBXQXw+hf/AM
 6pfrFnbDhxoGwuiVAOOfUj0mHgqT23qBiyHrQKYNFn0MWZvEi0bhk7H9EKSdKVKmRvny
 9o/9fK9XOL0ug2Y9TN0eMKM9G8DLLhACqtflQPlnnTGpvDDwz1EPKVOSRv50IgZETSIP
 CtRA==
X-Forwarded-Encrypted: i=1;
 AL+hErG6xr+nVEXUudT10gTZNIT6e4om6exI447Tk5C3brdkJw8Ogw98eUQAiomJpVhr9buv/rIITFRhZ75q@nongnu.org
X-Gm-Message-State: APuU4Z+TK/PwY6irolCED/PN10zjCLLFP/Lanad+0qBfcmN8tpq6RUx4
 jT7P9UN21EmiY+R3ifeCbmC/S7ckIZYES6WQKuHLjEvPHx3KC+3hf+keQ+0iPYiScMejHwT+CA7
 kaYvwoqy110D8UYbHKSo05WXCdGFOXsIlmGwdd6Y7Upp/AhYuULIkcG5ecA==
X-Gm-Gg: AZFdTZdC9UjU7wjfO1XWYrIzbpikjEBlNrL7g3Wrmsm1E85oFc+58aDXblHLXfXAH21
 /7BBgTyrOqyXGiI4jXUjuhd4V0dm2t5NmUNqlTzs9g+iDLQKiKCVqLP7146sGI+M1muW+O6DnkG
 FSJ54WXB6wz/xcB0NfMPoU6tD2R8zbSU2vMXlUQpaDiez1KERVX5SWg/vVUcmSfXJgCqImuwlHa
 gLBjum7xAPqpj6F1U/wq6j1+mOG/FVTPqcssQorB3zHpWkunrgbikEhs+VuSaZbtoqaZRBQH1rF
 vVFR+XfxLGzE7+TjNa/V/XQWlBZcd+0EcV1F/hWheepPmRKGfK5++BkuxsnBT8uOyExtBW46B00
 f4d9Gl0VkEJ4Wi690wg05s1UOZ8waPqUHo6HJvIzFFO6QVBFMU7nJ1afguO9PUAIKEeRtmF7oXC
 D/Qx7IVo0mBvDEgcJmQWYN9DzRQW780Zp0DE+rl39RXA==
X-Received: by 2002:a05:701b:4555:20b0:190:8f72:445e with SMTP id
 a92af1059eb24-1b556877915mr45753567c88.11.1796248313989; 
 Wed, 02 Dec 2026 13:51:53 -0800 (PST)
X-Received: by 2002:a05:701b:4555:20b0:190:8f72:445e with SMTP id
 a92af1059eb24-1b556877915mr45753542c88.11.1796248313426; 
 Wed, 02 Dec 2026 13:51:53 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55ff0e4e6sm87612649c88.11.2026.12.02.13.51.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:51:53 -0800 (PST)
Message-ID: <a9ec2979-6de6-4da3-aab6-a06d6e155a11@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:51:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 1/6] roms: add hexagonMVM submodule and minivm
 build
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
 <20261201214715.3042464-2-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201214715.3042464-2-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Kv5ijXGjWVpPN4npIWf1oyWnTczRqRfR
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b1092fb cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=seeRK0j3AXwB3fwpXh4A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NyBTYWx0ZWRfX8I7rndrvk9fp
 1mpEnewlV/vyzPOejS4klKgYUin6FHr0CE4gOjVq3ZPA8cJiaHwMQP3X6gViJXzDEe0ETY8IEN1
 wtuyooW4wLylWNmApneb3rUFav9oPrQouhvEu+6OLfFugMNJLJWkzC7Up8viECGQYZJ1MfhBA3j
 z4IOj7ZRGkc7ijrwiJBB5/lsihx6ZG4qZXNY0KFIFXnkm/LTy7H1LcDgt/v4BPiWVdTeMxjt3Aw
 eOIvfjOBX/RoO32L0xkO2zs1zSa+5hXbhzn/vuFjoSky39pAPjKYpqZNf36J+hvhorlITALVwRp
 xvJqyS8YFNnT6JgJMmz2QXkX4SDawdq/gz2Nr+aerqcw8odNlF8aKxKt8rcyqs6Ve5Mh+hmMZBi
 UOGGsBWYCUHK9VRQY5nhYDqP7Fx7vQ3aKdbeDpYs6mc3fYtxy/5+mM+UU/Nqm6ibM3COPo8f1d+
 8w0OXGXMxPLDalujpAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NyBTYWx0ZWRfX59Db9y2K9oeO
 PbN+DmfXHmDclJ+zTxwJD7XBNto2i+7sMoUV5hIj4HHJfcbvQ0PLXC9HnS0yPc8wSIbmGVALqcK
 0uOZmMBWzRMnovE7GCVV+1y0Jsk7Y/U=
X-Proofpoint-GUID: Kv5ijXGjWVpPN4npIWf1oyWnTczRqRfR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020087
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 1:47 PM, Brian Cain wrote:
> minivm is a Hexagon Virtual Machine monitor.
> 
> Build it with:
> 
>   make -C roms hexagon-minivm-<machine>
> 
> This needs the Rust nightly that hexagonMVM pins and lld called
> hexagon-unknown-none-elf-ld.lld in PATH.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  MAINTAINERS     |  1 +
>  .gitmodules     |  3 +++
>  roms/Makefile   | 24 ++++++++++++++++++++++++
>  roms/hexagonMVM |  1 +
>  4 files changed, 29 insertions(+)
>  create mode 160000 roms/hexagonMVM
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ad9dfc43898..e35c8d865a0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -1399,6 +1399,7 @@ F: docs/devel/hexagon-sys.rst
>  F: pc-bios/hexagon*
>  F: roms/hexagon-hypervisor
>  F: roms/hexagon-hypervisor-version
> +F: roms/hexagonMVM
>  
>  LoongArch Machines
>  ------------------
> diff --git a/.gitmodules b/.gitmodules
> index 7042b599f65..1a99b26994e 100644
> --- a/.gitmodules
> +++ b/.gitmodules
> @@ -48,3 +48,6 @@
>  [submodule "roms/hexagon-hypervisor"]
>  	path = roms/hexagon-hypervisor
>  	url = https://gitlab.com/qemu-project/hexagon-hypervisor.git
> +[submodule "roms/hexagonMVM"]
> +	path = roms/hexagonMVM
> +	url = https://gitlab.com/qemu-project/hexagonMVM.git
> diff --git a/roms/Makefile b/roms/Makefile
> index bcde6835851..723a736640e 100644
> --- a/roms/Makefile
> +++ b/roms/Makefile
> @@ -75,6 +75,12 @@ default help:
>  	@echo "  qboot              -- update qboot"
>  	@echo "  hppa-firmware      -- update 32- and 64-bit hppa firmware"
>  	@echo "  hexagon-qcs6490-cdsp -- update H2 firmware for qcs6490-cdsp"
> +	@echo "  hexagon-minivm-qcs6490-cdsp -- update minivm firmware for qcs6490-cdsp"
> +	@echo "  hexagon-minivm-sm8975-nsp -- update minivm firmware for sm8975-nsp"
> +	@echo "  hexagon-minivm-sa8775p-cdsp -- update minivm firmware for sa8775p-cdsp"
> +	@echo "  hexagon-minivm-sc8480xp-nsp0 -- update minivm firmware for sc8480xp-nsp0"
> +	@echo "  hexagon-minivm-sa8797p-nsp0 -- update minivm firmware for sa8797p-nsp0"
> +	@echo "  hexagon-minivm-sim -- update minivm firmware for the sim machine"
>  	@echo "  hexagon-sm8975-nsp -- update H2 firmware for sm8975-nsp"
>  	@echo "  hexagon-sa8775p-cdsp -- update H2 firmware for sa8775p-cdsp"
>  	@echo "  hexagon-sc8480xp-nsp0 -- update H2 firmware for sc8480xp-nsp0"
> @@ -247,6 +253,24 @@ hexagon_h2_common_flags = USE_PKW=0 TARGET=opt NULL_ANGEL_TRAP=1 \
>  	H2K_GIT_COMMIT_LONG=0x$(H2K_COMMIT) \
>  	JFLAG=-j$(shell nproc)
>  
> +# Needs the Rust toolchain pinned by minivm and a Hexagon LLVM linker on PATH.

maybe just add a comment where (exactly) to find the correct Rust
toolchain version.

> +hexagon_minivm := hexagon-minivm-qcs6490-cdsp hexagon-minivm-sm8975-nsp \
> +	hexagon-minivm-sa8775p-cdsp hexagon-minivm-sc8480xp-nsp0 \
> +	hexagon-minivm-sa8797p-nsp0 hexagon-minivm-sim
> +
> +.PHONY: $(hexagon_minivm)
> +hexagon-minivm-qcs6490-cdsp: minivm_load_addr = 0x88f00000
> +hexagon-minivm-sa8775p-cdsp: minivm_load_addr = 0x9b800000
> +hexagon-minivm-sc8480xp-nsp0: minivm_load_addr = 0x8d900000
> +hexagon-minivm-sa8797p-nsp0: minivm_load_addr = 0x8d900000
> +hexagon-minivm-sm8975-nsp: minivm_load_addr = 0x9b900000
> +$(hexagon_minivm): hexagon-minivm-%:
> +	$(MAKE) -C hexagonMVM minivm \
> +		$(if $(minivm_load_addr),MINIVM_LOAD_ADDR=$(minivm_load_addr))
> +	cp hexagonMVM/target/hexagon-unknown-none-elf/release/minivm \
> +		../pc-bios/hexagon_minivm_$(subst -,_,$*)
> +	chmod -x ../pc-bios/hexagon_minivm_$(subst -,_,$*)
> +
>  .PHONY: hexagon-qcs6490-cdsp hexagon-sm8975-nsp \
>  	hexagon-sa8775p-cdsp hexagon-sc8480xp-nsp0 hexagon-sa8797p-nsp0 \
>  	$(hexagon_h2_booters) $(hexagon_h2_loadlinux)
> diff --git a/roms/hexagonMVM b/roms/hexagonMVM
> new file mode 160000
> index 00000000000..e71c14973e9
> --- /dev/null
> +++ b/roms/hexagonMVM
> @@ -0,0 +1 @@
> +Subproject commit e71c14973e9fe9e36238b27a6794df4e0701751a

For the rest,

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Regards,
Pierrick

