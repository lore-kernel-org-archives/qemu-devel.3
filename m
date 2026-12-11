Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965EB606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b7prbC6W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrA/PvPY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4ew-0002m1-1L; Fri, 11 Dec 2026 12:43:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4eL-0002AN-Kq
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:43:21 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4eJ-0001c0-Fs
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:43:17 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuJ6g2553275
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:43:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Asi0Ey5V/2PGMdl04yil6FG0sLTs+EYC/X+NtF03xZ0=; b=b7prbC6W3k7Ng5MX
 E71m6mEOamVa12vq5mn4Kj0P2IiiCWrpn1Lln6Td4hdYO1aHDBUwdrmcJ2g9zXCM
 nE/1eDai9RW+ZG2e3C3G4rocLmCZdizEJ9/O91IPwkNaBbu3r4ddA9Yba9jkeJM2
 w5vXr54AV2+fSL95GUzOjw9PA3u/+3bbN8+u6bhjetY3sUqfCSpY9U8TQAGwbPkm
 +ri4H2LG0O2smN414nyDtnpJb7Wyvc+s93dPlT+OjQE/o1mlQ2ubZG+KkPsgema4
 UL0Gw5QaWPQE5kQ0PUsXrVly+1h+JZEJByiWZTYyLlV29I9d78RcGryEokWgxaqI
 cboAYA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf2j14-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:43:13 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5b37993ecso3458250c88.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797010993; x=1797615793; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Asi0Ey5V/2PGMdl04yil6FG0sLTs+EYC/X+NtF03xZ0=;
 b=hrA/PvPY/0kjlecp4bfq8Yo6HtqRASNAJ8ZvG/y+q00HDUczpVypm5c+UljQjmd5rc
 YDzgPb1Istp9l5BOqGLcKknU2ZLojqhdcELuwnvuQEZ0QWpDpkRyOKkxWGVNq05BjY6O
 s4WPrcIIw2m6pkMETFImpPTunUKJu/1wKvCd4JQV75/kd4T5RvvUWxS0ofELxYCEvFtV
 sXtuWon/zC6//LFqWeukTydU2HqPyvzZ2NvwgS6J4rf09MHIUKCVvo+9EY24FGSAtvpz
 NzPTTpdlcgfrADHH33BtxQReIXVPP4ptxJl79RboUHo37CAmYbhK0E7153tB/WyW3yn4
 C7Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797010993; x=1797615793;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Asi0Ey5V/2PGMdl04yil6FG0sLTs+EYC/X+NtF03xZ0=;
 b=0lUE4Encwa5KjY4MAfrbtzjtIdkLVW0fmJThHWMmWK7DvOiwHtsaXepOuPvw3OkeW3
 rQ5r0Z1c8y+hoHhVzLZQbL7k68GveIkwJNQsjUW4JOsPPLL0mcNabTU3vdHbLCVfyNQh
 mx2/3lvdDe8jj1+lW9urINEAeJteLmpjqwV8vVBiLooZ0DbqmPAhUCHtbDIQVrtbGYiO
 vLsV3SwFmooAWp8KMj62EfLe2OCwA2eCXuat6YGrih2sT2dYpqm7W7VmecmOIIf2SGYy
 y4QWyNqnbRsRFlHxeoHB+gI8sjIuil8TtH8aClx+v2Ep3o/ny8vCiL1479RpV1HNXbic
 r3Vg==
X-Forwarded-Encrypted: i=1;
 AL+hErG0lZjGKlGaClg0MKr9KhQ6GYgpNnlt1AytJg49bKtO0yu4dbRXmEFeDbWOWfjl3iYgNUyPf4kZjrUm@nongnu.org
X-Gm-Message-State: APuU4Z91/ZRPTHnikx6ngLjRzJE0UFomUN38jLWfKpOvZ2RfkdVhSFTV
 jyGBwvG8LLxV1IlmF3sIgy/b1Uhv88GhwP2HLyEOuyAfQys/43tecgEKRwgbhHU0QQauZoYHCfr
 f4X6Xpec9p4ffc2wVrVYo79y5TYcN0ZwooBvSAy1xE4hCmMZBVkjSLEGupw==
X-Gm-Gg: AZFdTZdnfxgeJmtbUJrq4CVZEBzmcsp/hF+OX9Spjgbtj42bj0CUiOy8vbUOw/tP6dC
 BUnlqpV2a5yFt0DWhuCP/xbAR9AQjl6H9rqVLgj+ooc3RA46XO0ye+Vi8gfQ1gMGeXd9pg/zCNW
 iB4MYEKj2sRSUop59JGrVChNs8QqsBIqtN1w+Ds9bDzZ4u1zj9Dtq11YjWLOVUnN1sNhKbvCeV9
 5S8q6DyKF6Y0/lgOrKp1k8SeDmVj98rRtvjskbqYUY4jmvyb42g5KwyCJM8CsYrd5bAP906nK8y
 HXJGeV9DiulIeRz2syG1BbyAVWvvknStaVrGkmn+sDPg4CWrD2rMaPRKcwt7RjK4dwloCzfun1i
 LaeRzikZweZ7bXQwg5DemLLQR7fAHrNhr1PuNJKce5Q2gAocLIUc4NmkvqxBNPV2lXqcL5jZ+1k
 dshaoiOg3D+4l4bbfkaJqC4ry8VUAzRsnfMYWLxpTXUIQ=
X-Received: by 2002:a05:7022:b182:20b0:1b6:1ed4:a1b with SMTP id
 a92af1059eb24-1b61ed40c6bmr330378c88.11.1797010992671; 
 Fri, 11 Dec 2026 09:43:12 -0800 (PST)
X-Received: by 2002:a05:7022:b182:20b0:1b6:1ed4:a1b with SMTP id
 a92af1059eb24-1b61ed40c6bmr330365c88.11.1797010991989; 
 Fri, 11 Dec 2026 09:43:11 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b618941205sm7952965c88.1.2026.12.11.09.43.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:43:11 -0800 (PST)
Message-ID: <b49925a4-88b3-4e47-84fb-2550b9172998@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:43:10 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 48/48] hw/virtio/virtio-mem: unconditionally expose
 'unplugged-inaccessible'
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Yonggang Luo <luoyonggang@gmail.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-49-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261211124026.1712681-49-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX+Sipvv3v9m+w
 //07w+D9FYJII0a/ebbUd/mn7g7ct1E3ivHJq4DyXweKWIZEVIe8fRWRNLI+gLvoKbcpq0BoMWo
 1gO+FyGEztz4rWc7XGRgL+HZQPbwGho=
X-Proofpoint-ORIG-GUID: 7xUBUJnDzmoSZEBi9FTqSBP_zUU3d69P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX25fVjRbxo2qS
 siP6JsjfkkEpwUgXc+C+fE7jc1eUypafMd5kfLBa+gScnNVGjcNaOXBP/nujRFA+tyy4bCEcHkC
 vyXK6aSFveta3a2YGjE3GK3O6bMcMQqDKKYeLHUB5Km8NL3tdWv5Qnb5u6dh4lOIRynvMQMlith
 P4Ovodzrso9dwsXpy7fe+Xh4VDv48deCMsMJL1mNw/zsG6U19pPUyeY2nCUd2aSIwnb2WtGexme
 IZV91En1RQA4906OUMLkPppT4Iki2N71Bx15EeL6mkv2zhve07y8MqZ6XOOB9lEUcBa7kOlGJ8Z
 86NfW5SMLr5HJCfFuDZ+ZZSe6b5EEY3Pg4pmvI+9TB8P9bJObcOF1gDAtsYpLykkck80mqJEIGc
 0L3f5/5QYX1RtaT8MfPB1xxkYfba8L+bU42V3MA7Jpsvdta0K2FCTOV83vGkX4Qmd/FFTw4iXzj
 eZJo7V776zoi+tYc4Ng==
X-Proofpoint-GUID: 7xUBUJnDzmoSZEBi9FTqSBP_zUU3d69P
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c3631 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=Y5A9QSZKKWHrDnIorTMA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 4:40 AM, Daniel P. Berrangé wrote:
> From: Yonggang Luo <luoyonggang@gmail.com>
> 
> With the multi-target work, the goal is to move to a single
> unified QOM tree that applies universally across all targets.
> This complements the migration away from instance level
> properties to class level properties, which again aims to
> ensure a statically defined stable QOM object model for each
> class.
> 
> This requires that properties are either unconditionally
> registered in the class, with invalid options rejected
> at runtime (for example, during realize()), or that distinct
> subclasses are used for specialized use cases that need a
> distinct impl for some targets.
> 
> It is harmless to have the 'unplugged-inaccessible' property
> registered unconditionally so take the simple option.
> 
> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
> [DB: declare support per machine class instead of harcoding
>      a architecture target]
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  hw/i386/microvm.c        |  1 +
>  hw/i386/pc.c             |  1 +
>  hw/virtio/virtio-mem.c   | 31 +++++++------------------------
>  include/hw/core/boards.h |  5 +++++
>  4 files changed, 14 insertions(+), 24 deletions(-)
> 
> diff --git a/hw/i386/microvm.c b/hw/i386/microvm.c
> index 18983a363bd..7675b33679b 100644
> --- a/hw/i386/microvm.c
> +++ b/hw/i386/microvm.c
> @@ -644,6 +644,7 @@ static void microvm_class_init(ObjectClass *oc, const void *data)
>      mc->default_cpu_type = TARGET_DEFAULT_CPU_TYPE;
>      mc->nvdimm_supported = false;
>      mc->default_ram_id = "microvm.ram";
> +    mc->has_virtiomem_legacy_guests = true;
>  
>      /* Avoid relying too much on kernel components */
>      mc->default_kernel_irqchip_split = true;
> diff --git a/hw/i386/pc.c b/hw/i386/pc.c
> index d14a8210641..ea07cab3ed7 100644
> --- a/hw/i386/pc.c
> +++ b/hw/i386/pc.c
> @@ -1713,6 +1713,7 @@ static void pc_machine_class_init(ObjectClass *oc, const void *data)
>      mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L2] = true;
>      mc->smp_props.cache_supported[CACHE_LEVEL_AND_TYPE_L3] = true;
>      mc->default_ram_id = "pc.ram";
> +    mc->has_virtiomem_legacy_guests = true;
>      pcmc->default_smbios_ep_type = SMBIOS_ENTRY_POINT_TYPE_AUTO;
>  
>      object_class_property_add(oc, PC_MACHINE_MAX_RAM_BELOW_4G, "size",
> diff --git a/hw/virtio/virtio-mem.c b/hw/virtio/virtio-mem.c
> index b8780982ff1..241a18ade79 100644
> --- a/hw/virtio/virtio-mem.c
> +++ b/hw/virtio/virtio-mem.c
> @@ -36,22 +36,6 @@
>  
>  static const VMStateDescription vmstate_virtio_mem_device_early;
>  
> -static bool virtio_mem_has_legacy_guests(void)
> -{
> -    /*
> -     * We only had legacy x86 guests that did not support
> -     * VIRTIO_MEM_F_UNPLUGGED_INACCESSIBLE. Other targets don't have
> -     * legacy guests.
> -     */
> -    switch (target_arch()) {
> -    case SYS_EMU_TARGET_I386:
> -    case SYS_EMU_TARGET_X86_64:
> -        return true;
> -    default:
> -        return false;
> -    }
> -}
> -
>  /*
>   * Let's not allow blocks smaller than 1 MiB, for example, to keep the tracking
>   * bitmap small.
> @@ -814,6 +798,7 @@ static void virtio_mem_prepare_memslots(VirtIOMEM *vmem)
>  static void virtio_mem_device_realize(DeviceState *dev, Error **errp)
>  {
>      MachineState *ms = MACHINE(qdev_get_machine());
> +    MachineClass *mc = MACHINE_CLASS(object_get_class(OBJECT(ms)));
>      int nb_numa_nodes = ms->numa_state ? ms->numa_state->num_nodes : 0;
>      VirtIODevice *vdev = VIRTIO_DEVICE(dev);
>      VirtIOMEM *vmem = VIRTIO_MEM(dev);
> @@ -860,7 +845,7 @@ static void virtio_mem_device_realize(DeviceState *dev, Error **errp)
>      rb = vmem->memdev->mr.ram_block;
>      page_size = qemu_ram_pagesize(rb);
>  
> -    if (virtio_mem_has_legacy_guests()) {
> +    if (mc->has_virtiomem_legacy_guests) {
>          switch (vmem->unplugged_inaccessible) {
>          case ON_OFF_AUTO_AUTO:
>              if (virtio_mem_has_shared_zeropage(rb)) {
> @@ -880,7 +865,11 @@ static void virtio_mem_device_realize(DeviceState *dev, Error **errp)
>              break;
>          }
>      } else {
> -        vmem->unplugged_inaccessible = ON_OFF_AUTO_ON;
> +        if (vmem->unplugged_inaccessible != ON_OFF_AUTO_ON) {
> +            error_setg(errp, "'%s' must be 'on' for this machine",
> +                       VIRTIO_MEM_UNPLUGGED_INACCESSIBLE_PROP);
> +            return;
> +        }
>      }
>  
>      if (vmem->dynamic_memslots &&
> @@ -1573,9 +1562,6 @@ static const Property virtio_mem_properties[] = {
>                       early_migration, true),
>      DEFINE_PROP_BOOL(VIRTIO_MEM_DYNAMIC_MEMSLOTS_PROP, VirtIOMEM,
>                       dynamic_memslots, false),
> -};
> -
> -static const Property virtio_mem_legacy_guests_properties[] = {
>      DEFINE_PROP_ON_OFF_AUTO(VIRTIO_MEM_UNPLUGGED_INACCESSIBLE_PROP, VirtIOMEM,
>                              unplugged_inaccessible, ON_OFF_AUTO_ON),
>  };
> @@ -1640,9 +1626,6 @@ static void virtio_mem_class_init(ObjectClass *klass, const void *data)
>      RamDiscardSourceClass *rdsc = RAM_DISCARD_SOURCE_CLASS(klass);
>  
>      device_class_set_props(dc, virtio_mem_properties);
> -    if (virtio_mem_has_legacy_guests()) {
> -        device_class_set_props(dc, virtio_mem_legacy_guests_properties);
> -    }
>      dc->vmsd = &vmstate_virtio_mem;
>  
>      set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> diff --git a/include/hw/core/boards.h b/include/hw/core/boards.h
> index 3fab1d26928..8d08b4cc6ca 100644
> --- a/include/hw/core/boards.h
> +++ b/include/hw/core/boards.h
> @@ -265,6 +265,10 @@ typedef struct {
>   * @has_loadparm:
>   *    Whether the machine supports use of the 'loadparm' property
>   *    on bootable devices.
> + * @has_virtiomem_legacy_guests:
> + *    Whether the machine needs to support guests with the
> + *    configurable unplugged-inaccessible property for virtio
> + *    devices
>   */
>  struct MachineClass {
>      /*< private >*/
> @@ -322,6 +326,7 @@ struct MachineClass {
>      bool auto_enable_numa;
>      bool cpu_cluster_has_numa_boundary;
>      bool has_loadparm;
> +    bool has_virtiomem_legacy_guests;
>      SMPCompatProps smp_props;
>      const char *default_ram_id;
>  

Same here, let's add an interface for this, so machine can choose to
implement it or not if they provide support.

