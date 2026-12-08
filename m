Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D226F606A684
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jScW5hkm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LweO//kS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xazsP-0006JX-5w; Tue, 08 Dec 2026 13:25:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xazsD-0006HP-AY
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:25:09 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xazs8-0005NZ-24
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 13:25:08 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8I7DAH1545796
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 18:25:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5cGgHA599sNJi3pGJGt/tnNaVtp1SFoF+a2CFcN1UjE=; b=jScW5hkmhEp+zMWP
 CEUFFZ0fMSG/ZTSWj4GBRlekDx5FwOdNijytg2X61X6IFlR/WiyjRO72rzgQtI6q
 QdnOlG31GKb7wvIZnEqfDMLVUA3PALM9T9VQDOaC/xr6PNRxAPLnYmJgnMIYSupE
 6h1ZNyrrfS8bS2+hFEpa4pSAHlfc/lYaWCTjDnddp6RzpuTMbqH3qXJ1Xy5RBbEJ
 P00uoWCJ+Sia1zYUeeHXe8Ei8EsTNWOWmXFGJjHX8BpA8ZPMYjuRwzn1Et8lN2P4
 UfWbhZm1bglyQUv7ou+e0kI54EU8CZ32gzuXGUE87uOrzne+AWYo2hXd42PWW2J4
 PLioog==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yjbvh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 18:24:59 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7db1419baffso67117137.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 10:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796754280; x=1797359080; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5cGgHA599sNJi3pGJGt/tnNaVtp1SFoF+a2CFcN1UjE=;
 b=LweO//kSH6sVt7to26AxJEvoPKTbCbjPBkeamKLXoHSVTXQlszjOcBb3hrn72VuQG0
 DxuZYiGKybTSp9yX6m3xNryM5OZoBr8OCRFLaRZP/tegKanIQs+k1T2h3WtJQH2qnC7T
 vEvMQ5fth1IqOzA9YX2ijVLZdX9tiGX2z6E8tE4y7qJrVqp/lFfZ/tKOpvwYM6puhDiJ
 jh7R0DF+eFW7MbYg0o7r6qbQthmVHYkZmKUPiQc0haDIP0P3cYESEJKs57TvoAap0M6i
 7ACFfDz05njoIofLg/y9M/gn5bodjXVxL/dwnJNupD5EnTCsijPQGx8mfr44H0Vw14KL
 8hIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796754280; x=1797359080;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5cGgHA599sNJi3pGJGt/tnNaVtp1SFoF+a2CFcN1UjE=;
 b=cEKMijU37mPVYZpCB4Y4InKlHDMd1RN8MAfG44/fDLJecC38iWq3LoNQKpXcJ1sSHn
 bbhlnUkgqKY2C3McPw8/R2Jy16KCqYufiZEJ/7zmqnpwiAKjEuLVhs9EJrBDUmjzwRF4
 kCKEi3OWTri9VfUHsx9xyh7a9LnlVca/ckLa3hNpt8WPzJa22SbpGu09w3R8xtukCJER
 m4Zpdt5TUxhPTchgHiuh5V9XTZQLIz9YVFOSpxck2Trko+qUbbJZMNsxBOsR03aiq4Gz
 +IhgElUxcxZ/xAaUhX7zX4ZIEyLa0i1lSsFT6+OEAkykVwf+5IerOH1Xq0f1RlVz0wL0
 elAw==
X-Forwarded-Encrypted: i=1;
 AL+hErFOXv8ipw2HiAZJfeSxV+XGNBplauNVeGSNrukuNJX0IjFIQd7CsfkmgGyjAwiMmWUmw5RWTSQaqu5C@nongnu.org
X-Gm-Message-State: AB4q+uE5fjIkZ+VQ1TX/oWQGkljSILdLnuFe6LJQS7mHXxDabD2EC5gB
 wqo9x8KmhGwiiLtr8q7uJOcYnkKcM66mdcJ/TIF93Z2kxIwgoxGzB/6qweN1hJ1JKvdhoGwUfjL
 X3uY5MskCkPdd8JjrCM50oS2/XNiT222bJ88U0zqdwjEMF505uWuhTwp+qg==
X-Gm-Gg: AZFdTZdKen+/+WXx7+ReOpI2E7AAFiXac/njrG0slMNLiXa3+51VVVG5gG1kbsL/G7A
 9dqk/XPokhfNUGm9sUDRNbdwX9ytUkR6v50ErsCuqCJD4TAbCkAwPTIRsocDW1FKr7DV9quEd04
 PZpsZ0nlHLzYAwG5VnfYmcETqhNNYCpZOyQky6uAkXLvSgPp6NIyZuHHO/N1mQNx098ftaf1YUd
 YsNliUMSahW5d15gFKf3obdGl32xdip0j4CH/dO7e8yuXTIVAos9dPLfXXKZSuuXHicoewzl3O/
 zKzx0NCrV6D/negz8Rgik+izOKvWz4SEKEivN+g6z9v93sbNLwtqCvlesMYzfPLC2bSH8G4EmDx
 G8K6QqIGgTa/XVZlQ7DV1cSr9/xc0/CvkYnMbt1ZWc22sWeCSmT+LG3Dokw8/BEkOgutPIC4KGF
 a0Op5tZw==
X-Received: by 2002:a05:6102:6c7:b0:7db:2e75:9d98 with SMTP id
 ada2fe7eead31-7db2e75b4bemr5228845137.29.1796754279969; 
 Tue, 08 Dec 2026 10:24:39 -0800 (PST)
X-Received: by 2002:a05:6102:6c7:b0:7db:2e75:9d98 with SMTP id
 ada2fe7eead31-7db2e75b4bemr5228812137.29.1796754279354; 
 Tue, 08 Dec 2026 10:24:39 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be58f7sm736023f8f.12.2026.12.08.10.24.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 10:24:38 -0800 (PST)
Message-ID: <389ac7d1-a89f-47d5-a463-c2f8f994828e@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 19:24:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pcie: block DMA access to ECAM
Content-Language: en-US
To: "Michael S. Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
References: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NiBTYWx0ZWRfX3FCbFbIV4Rcv
 07khjhFbHTUbkKnEvV/yxUUwMPVVjEd8rk8kgJXH6F+jxyB+PDGo/7KwVYTq2jP5/LlvHNkd7Yv
 6FE3xrK0zOlu8SSmoLTBayhLiyFGS2eJ9SFxbI2HjP+WbV3cv16DFUqR56rs3wYQHlcvorqr7rZ
 OaGHdYXBQxJ8gs+tHRRCqjg40uvVSKAwH+Ifc93wXMAe/jKovnTWyAIzamw1ztC1iRizxKF8SV4
 oEVfCwEVuKsgweChxaK8Wg75wLbCLKUE3nT/Oh527CHh1w0LvTW3U4iuI01JWGgSMJRjCdaRojM
 uVWMKTa9Bo6bmxb9qxLdAHDm4E+4vdQcjzB2BWaR1DpWLJZuqk7ttupSaQI85HUJEf9CIw4h7ep
 ueOCQHR5p7sdxMSu765lqkppNyTz0EB5mir7xcle2HoxWzwHakzR1CM8S7XX0nP3fFd03LGpoe2
 iVMri5AufnBfFTCymVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NiBTYWx0ZWRfX4MlF5nTycd9A
 nPu4DjIJ/NzjyqceQi5+z5VTwfOUHHEjVwMrOYgpeQDRDdZiMF6olU6WvGHVl/mYA2EVDtNU7lw
 nNHr9vHEtbnE5aLsraHBZfgRpXz7iaA=
X-Proofpoint-GUID: 2vV83NQkJ5LV4gyj3lA5XN4TPJyETxQ9
X-Proofpoint-ORIG-GUID: 2vV83NQkJ5LV4gyj3lA5XN4TPJyETxQ9
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b184b7b cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=69wJf7TsAAAA:8 a=20KFwNOVAAAA:8 a=_pnsiOn-UVhXdmLsYrwA:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080066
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

On 8/12/26 18:40, Michael S. Tsirkin wrote:
> PCIe devices normally should not be able to target the ECAM with DMA:
> the PCI express spec says things like (emphasis mine):
>      For those systems that implement the ECAM, the PCI Express Host
>      Bridge is required to translate the memory-mapped PCI Express
>      Configuration Space *accesses from the host processor* to PCI Express
>      configuration transactions.
> 
> But in QEMU, the ECAM is just MMIO, and QEMU is using same access rules
> for devices as for the CPU (esp when no IOMMU).  Thus, any device that
> can issue a memory access can corrupt PCI config, triggering things like
> reset,hotplug etc which we never envisioned to be device-triggerable.
> 
> To fix, add is_dma flag to MemTxAttrs, make DMA helpers set it, and
> make ECAM reject it.  This way, device accesses to ECAM fail like they
> do on real hardware.
> 
> Fixes: a9f49946113 ("pcie_host: pcie_host: introduce pcie_host to handle MMIO for pcie extended config space")

Commit a9f499461132 is "pci: pcie host and mmcfg support".

> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4895

Resolves:

> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5140

Resolves:

> CVE: CVE-2026-144214

Fixes:?

Cc: qemu-stable@nongnu.org?

> AI-used-for: code
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>   include/exec/memattrs.h | 2 ++
>   include/system/dma.h    | 1 +
>   hw/pci/pcie_host.c      | 8 ++++++++
>   3 files changed, 11 insertions(+)
> 
> diff --git a/include/exec/memattrs.h b/include/exec/memattrs.h
> index 52ee9552491..7692986924d 100644
> --- a/include/exec/memattrs.h
> +++ b/include/exec/memattrs.h
> @@ -48,6 +48,8 @@ typedef struct MemTxAttrs {
>       unsigned int debug:1;
>       /* Requester ID (for MSI for example) */
>       unsigned int requester_id:16;
> +    /* Access by device DMA (as opposed to by a CPU) */
> +    unsigned int is_dma:1;

Interesting.

Good enough to fix a CVE class.

>       /*
>        * PID (PCI PASID) support: Limited to 8 bits process identifier.
> diff --git a/include/system/dma.h b/include/system/dma.h
> index 82e7ad54374..e35136ce475 100644
> --- a/include/system/dma.h
> +++ b/include/system/dma.h
> @@ -84,6 +84,7 @@ static inline MemTxResult dma_memory_rw_relaxed(AddressSpace *as,
>                                                   DMADirection dir,
>                                                   MemTxAttrs attrs)
>   {
> +    attrs.is_dma = 1;
>       return address_space_rw(as, addr, attrs,
>                               buf, len, dir == DMA_DIRECTION_FROM_DEVICE);
>   }
> diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
> index 3717e1a0861..035833f57c3 100644
> --- a/hw/pci/pcie_host.c
> +++ b/hw/pci/pcie_host.c
> @@ -67,10 +67,18 @@ static uint64_t pcie_mmcfg_data_read(void *opaque,
>       return pci_host_config_read_common(pci_dev, addr, limit, len);
>   }
>   
> +static bool pcie_mmcfg_accepts(void *opaque, hwaddr addr,
> +                                     unsigned size, bool is_write,
> +                                     MemTxAttrs attrs)
> +{
> +    return !attrs.is_dma;
> +}
> +
>   static const MemoryRegionOps pcie_mmcfg_ops = {
>       .read = pcie_mmcfg_data_read,
>       .write = pcie_mmcfg_data_write,
>       .endianness = DEVICE_LITTLE_ENDIAN,
> +    .valid.accepts = pcie_mmcfg_accepts,
>   };

- What about MSIX?

pci_msi_trigger -> address_space_stl_le

- A vring can be placed over ECAM, so the virtio_*_cached()
helpers also reach this path.

- Some devices with own DMA AddressSpace, for example the GIC ITS,
guest can map the ITS device table in ECAM, see:

its_writel() -> extract_table_params() s->dt.base_addr = ECAM

then a ITS MAPD command triggers:

process_mapd() -> update_dte() -> address_space_stq_le()
using previously configured ECAM address via table_entry_addr(),
attrs.is_dma is not set and pcie_mmcfg_accepts() passes, and
pcie_mmcfg_data_write() is reached.

GIC redistributor pending-table looks similar to that pattern.

I suppose we can find such path in other devices with own DMA AS
commonly used by SoC models.

I haven't looked at the map/unmap path, worth auditing before
marking the CVE as fixed IMHO.

Regards,

Phil.

