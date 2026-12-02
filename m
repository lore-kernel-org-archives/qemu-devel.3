Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF368606A32C
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Oxm08wMN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYks1-0007nC-RY; Wed, 02 Dec 2026 08:59:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xYks0-0007mh-E5; Wed, 02 Dec 2026 08:59:40 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xYkrw-0000aB-VX; Wed, 02 Dec 2026 08:59:40 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2AM3ZR237458; Wed, 2 Dec 2026 13:59:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=FcuUfP
 yhoXzJ/rItQjbDrQ883jMMWcmAUE0ETTOlWzU=; b=Oxm08wMNGbeRZEbKxf+6CY
 QMhK9sczbvl2mqf7kQRGGQ+UO9xmH/tIDncPdpPGj/bo2fCmlIf0qCxKa01l7OVS
 lflBp/+NJQe37CJlnQ+2BEbdp+A8AXJDJHuMXLaS8gEh5tPlD3I2ZT8WskZzQMSi
 loaEYtdvik8bK+99XTvJFyzmRGgtyvfDwEcoqgJWteWqiKpAsk1l9fMnNAU/07zG
 +KpdUR/B2xCb3AHJPuWE9j30cPO9NP3gWgVBBbDyU4UuPTyht81CZNh7hWpp7ojS
 /+5ajH7YKU2nWuTk3YwrvWxDpKOYp8aIQx/G+5rWpzjVF2656EiQ84auhsml42uA
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp622tb-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 13:59:28 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2BT8W72799641; Wed, 2 Dec 2026 13:59:27 GMT
Received: from smtprelay07.fra02v.mail.ibm.com ([9.218.2.229])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j9v5w58fa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 13:59:27 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay07.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2DxNt649283430
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 13:59:23 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 527CD2004B;
 Wed,  2 Dec 2026 13:59:23 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1EF7520040;
 Wed,  2 Dec 2026 13:59:19 +0000 (GMT)
Received: from [9.124.212.61] (unknown [9.124.212.61])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 13:59:18 +0000 (GMT)
Message-ID: <610fff2f-49b1-4313-bbc5-3e079a0c2b13@linux.ibm.com>
Date: Wed, 2 Dec 2026 19:29:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 5/8] ppc/spapr: add block device backend to VOF
 open/read/write/seek services
To: Utkarsh Verma <uverma@linux.ibm.com>, BALATON Zoltan <balaton@eik.bme.hu>
Cc: qemu-devel@nongnu.org, qemu-ppc@nongnu.org, aik@amd.com,
 avnish@linux.ibm.com, pbonzini@redhat.com, th.huth@posteo.eu,
 sbhat@linux.ibm.com, harshpb@linux.ibm.com, amachhiw@linux.ibm.com,
 rathc@linux.ibm.com, philmd@linaro.org, npiggin@gmail.com,
 marcandre.lureau@redhat.com, fam@euphon.net, alex.bennee@linaro.org,
 richard.henderson@linaro.org
References: <20261002052605.605858-1-uverma@linux.ibm.com>
 <20261002052605.605858-6-uverma@linux.ibm.com>
 <ae59611f-fede-edf8-3824-ea04671276a9@eik.bme.hu>
 <b82de4bb-9957-49d6-8858-21a949cd7d47@linux.ibm.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <b82de4bb-9957-49d6-8858-21a949cd7d47@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: nqXGNAPP9UHtVKETRfNV95P5ItpYerGc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX3u3roiIIwxOb
 6j4T/foTH3T/8hmMunMf5BYMzk9+exVPh4ldVajYXu6Fvy6J10vd0l3XoVm+gN9oGDRAocBtCI5
 LPjofwtJp4hJ7NePzX3D7HIAD45m0SI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX1cxalYMYqi2/
 GuqSRm4KKwEiSsXPtdWUgo0C8lTHeACv3ph+iJi3H3Z5iHQ2GcXK+xWqWEzeOH6+uKJ9k2DZ3K1
 YpRtKHxX60ncfZcf+ZNPCZFUVWw1QWrDq4MCk6hqfI4ytk4lV1pN6dSUT3gpOeMo/TPP2456NhC
 hjvJ7G4vYSN2ZgTWF8KHQzExzx6oOrJ4oVJBhP2UqOIhqULw7eBZ5ipn6AaYg6Y8MfwGh1vMyqY
 N/ZcIhUChwyg89r0TUFMPYeD1XhETSVoCTAQ/wFzwYDZgCDrhAjrclEw/TbGgHKoMv0DcK7zAtB
 +iy2ZwgZHOR8dkmDH4qAjvGGlt7fzSjTZmSM+reaunJtlZRnvtqMSqA1WHxH7YKDSlQE+8hb8q1
 BGoyR8KqHSB8vrvZsDMBkMwYXUwruA6O8DBejo6aEH0vLNGW1/NULPgPfmJIF91r0/U3nO+NKUl
 GoNlN9fikweAYKKb2OQ==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b102440 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=gEfo2CItAAAA:8
 a=VnNF1IyMAAAA:8 a=U1SchSgMt_s-9BxVeX8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: thDH_vacrSRNYY_rzRLq8Prl3il5nUSa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020054
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 08/10/26 2:54 PM, Utkarsh Verma wrote:
> 
> 
> On 10/7/26 11:50 PM, BALATON Zoltan wrote:
>> On Fri, 2 Oct 2026, uverma@linux.ibm.com wrote:
>>> From: Utkarsh Verma <uverma@linux.ibm.com>
>>>
>>> Extend the VOF client interface to support block device I/O through the
>>> sPAPR SCSI disk, which is needed by bootloaders such as GRUB during VOF
>>> disk boot.
>>>
>>> Add BlockBackend and position tracking fields to OfInstance and use them
>>> in vof_seek(), vof_write() and vof_read() to extend their functionality
>>> to handle block devices as well.
>>>
>>> In vof_do_open(), detect "disk" FDT nodes, extract the SRP LUN from the
>>> path string, and use scsi_device_find() + blk_by_dev() to obtain the
>>> matching BlockBackend.
>>>
>>> Add vof_seek() to implement the OpenFirmware "seek" client service,
>>> which was previously missing.
>>>
>>> AI-used-for: code
>>> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
>>> ---
>>> Changelog:
>>> v2:
>>> - vof_do_open(): replaced brute force blk_next() loop with
>>>  vof_find_vscsi_bus() + scsi_device_find() + blk_by_dev() for a SCSI
>>>  disk discovery.
>>> - vof_write() block path: capped I/O to VOF_BLK_BUF_SIZE (64 KB) per
>>>  iteration, checked blk_flush() return value, added bdrv_is_read_only()
>>>  guard before any write attempt.
>>> - vof_write() serial path: fixed an existing bug, which did not advance
>>>  the buffer after each iteration and returned the remaining len instead
>>>  of bytes written.
>>> - vof_read() block path: added the same loop pattern as vof_write(),
>>>  advancing buf and position correctly per iteration.
>>> - path_offset(): added wildcard fallback so "disk@<srp-lun>" paths
>>>  resolve to the parent's generic "disk" FDT subnode.
>>> ---
>>> hw/ppc/trace-events |   2 +
>>> hw/ppc/vof.c        | 217 +++++++++++++++++++++++++++++++++++++++++++-
>>> 2 files changed, 215 insertions(+), 4 deletions(-)
>>>
>>> diff --git a/hw/ppc/trace-events b/hw/ppc/trace-events
>>> index dbdcfada26..a61398ecb2 100644
>>> --- a/hw/ppc/trace-events
>>> +++ b/hw/ppc/trace-events
>>> @@ -78,6 +78,7 @@ vof_error_unknown_service(const char *service, int 
>>> nargs, int nret) "\"%s\" args
>>> vof_error_unknown_method(const char *method) "\"%s\""
>>> vof_error_unknown_ihandle_close(uint32_t ih) "ih=0x%x"
>>> vof_error_unknown_path(const char *path) "\"%s\""
>>> +vof_error_seek(uint32_t ih) "ih=0x%x"
>>> vof_error_write(uint32_t ih) "ih=0x%x"
>>> vof_error_read(uint32_t ih) "ih=0x%x"
>>> vof_finddevice(const char *path, uint32_t ph) "\"%s\" => ph=0x%x"
>>> @@ -92,6 +93,7 @@ vof_interpret(const char *cmd, uint32_t param1, 
>>> uint32_t param2, uint32_t ret, u
>>> vof_package_to_path(uint32_t ph, const char *tmp, int ret) "ph=0x%x 
>>> => %s len=%d"
>>> vof_instance_to_path(uint32_t ih, uint32_t ph, const char *tmp, int 
>>> ret) "ih=0x%x ph=0x%x => %s len=%d"
>>> vof_instance_to_package(uint32_t ih, uint32_t ph) "ih=0x%x => ph=0x%x"
>>> +vof_seek(uint32_t ih, uint64_t pos) "ih=0x%x pos=0x%"PRIx64
>>> vof_write(uint32_t ih, unsigned cb, const char *msg) "ih=0x%x [%u] 
>>> \"%s\""
>>> vof_read(uint32_t ih, unsigned cb, const char *msg) "ih=0x%x [%u] 
>>> \"%s\""
>>> vof_avail(uint64_t start, uint64_t end, uint64_t size) 
>>> "0x%"PRIx64"..0x%"PRIx64" size=0x%"PRIx64
>>> diff --git a/hw/ppc/vof.c b/hw/ppc/vof.c
>>> index 6f6d424347..d4b57b3b46 100644
>>> --- a/hw/ppc/vof.c
>>> +++ b/hw/ppc/vof.c
>>> @@ -11,6 +11,7 @@
>>>
>>> #include CONFIG_DEVICES /* CONFIG_PSERIES */
>>> #include "qemu/osdep.h"
>>> +#include "qemu/cutils.h"
>>> #include "qemu/ctype.h"
>>> #include "qemu/timer.h"
>>> #include "qemu/range.h"
>>> @@ -25,6 +26,9 @@
>>> #include "trace.h"
>>>
>>> #include "hw/ppc/spapr_vio.h"
>>> +#include "hw/scsi/scsi.h"
>>> +#include "system/block-backend.h"
>>> +#include "block/block-io.h"
>>> #include <libfdt.h>
>>>
>>> /*
>>> @@ -38,6 +42,7 @@
>>> #define VOF_MAX_METHODLEN   256
>>> #define VOF_MAX_FORTHCODE   256
>>> #define VOF_VTY_BUF_SIZE    256
>>> +#define VOF_BLK_BUF_SIZE    (64 * 1024)
>>
>> * KiB instead of 1024?
>>
> Sure, will use KiB and fix it for SPAPR_VOF_PREP_MAX_SIZE in spapr_vof.c 
> as well in v3.
> 
>>>
>>> typedef struct {
>>>     uint64_t start;
>>> @@ -47,6 +52,8 @@ typedef struct {
>>> typedef struct {
>>>     char *path; /* the path used to open the instance */
>>>     uint32_t phandle;
>>> +    BlockBackend *blk;
>>> +    uint64_t pos; /* current position for seek operations */
>>>     void *vty;
>>> } OfInstance;
>>>
>>> @@ -138,6 +145,8 @@ static int path_offset(const void *fdt, const 
>>> char *path)
>>> {
>>>     g_autofree char *p = NULL;
>>>     char *at;
>>> +    char *last_slash;
>>> +    int offset;
>>>
>>>     /*
>>>      * https://www.devicetree.org/open-firmware/bindings/ppc/release/ 
>>> ppc-2_1.html#HDR16
>>> @@ -156,7 +165,76 @@ static int path_offset(const void *fdt, const 
>>> char *path)
>>>             }
>>>     }
>>>
>>> -    return fdt_path_offset(fdt, p);
>>> +    offset = fdt_path_offset(fdt, p);
>>> +    if (offset >= 0) {
>>> +        return offset;
>>> +    }
>>> +
>>> +    /*
>>> +     * Apply the OF wildcard rule for vSCSI disk paths. A path 
>>> ending in
>>> +     * disk@<srp-lun> has no per-LUN FDT node, instead the FDT 
>>> contains a single
>>> +     * generic "disk" child (no srp-lun appended to the path). The 
>>> phandle is
>>> +     * shared by all LUNs on the adapter, matching the Open Firmware 
>>> behaviour.
>>> +     */
>>> +    last_slash = strrchr(p, '/');
>>> +    if (last_slash && strncmp(last_slash + 1, "disk@", 5) == 0) {
>>> +        int parent_off;
>>> +
>>> +        *last_slash = '\0';
>>> +        parent_off = fdt_path_offset(fdt, p);
>>> +        if (parent_off >= 0) {
>>> +            int child_off = fdt_subnode_offset(fdt, parent_off, 
>>> "disk");
>>
>> I'm not sure how this should work but what if there are multiple disk 
>> nodes such as disk@0 disk@1 or similar? Should this look for the 
>> original ending of the path instead of just "disk"?
>>
> There is only one "disk" child node under the vSCSI adapter regardless 
> of how many physical disks are attached. It seems a little weird that 
> only one disk node is created even for multiple vSCSI disks, but that is 
> the actual open firmware behaviour, I cross checked with the device tree 
> data on a pseries LPAR machine and with the SLOF implementation of it as 
> well.
> So, the GRUB only searches for a "disk" child node under the vscsi 
> adapter and then calls the vscsi-report-luns method to get the full path 
> of the individual disks and passes the same path to firmware while 
> calling open. So, GRUB doesn't rely on FDT disk data to search the disk, 
> it calls the vscs-report-luns method to get the full disk path.
> This is why I strip the @<srp-lun> part in the path before searching the 
> FDT, the node it needs to resolve to is always the shared "disk" child 
> node.
> 
>>> +            if (child_off >= 0) {
>>> +                return child_off;
>>> +            }
>>> +        }
>>> +    }
>>> +
>>> +    return offset;
>>> +}
>>> +
>>> +/*
>>> + * Return the SCSIBus for a v-scsi@<reg> path, or NULL if not found.
>>> + */
>>> +static SCSIBus *vof_find_vscsi_bus(MachineState *ms, const char *path)
>>> +{
>>> +#ifdef CONFIG_PSERIES
>>> +    SpaprMachineState *spapr = SPAPR_MACHINE(ms);
>>> +    const char *at;
>>> +    const char *endptr;
>>> +    unsigned long reg;
>>> +    SpaprVioDevice *vdev;
>>> +    BusState *bus;
>>> +
>>> +    if (!spapr || !spapr->vio_bus) {
>>> +        return NULL;
>>> +    }
>>> +
>>> +    at = strstr(path, "v-scsi@");
>>> +    if (!at) {
>>> +        return NULL;
>>> +    }
>>> +    at = strchr(at, '@');
>>> +    if (!at) {
>>> +        return NULL;
>>> +    }
>>> +
>>> +    if (qemu_strtoul(at + 1, &endptr, 16, &reg) || endptr == at + 1) {
>>> +        return NULL;
>>> +    }
>>> +
>>> +    vdev = spapr_vio_find_by_reg(spapr->vio_bus, (uint32_t)reg);
>>> +    if (!vdev) {
>>> +        return NULL;
>>> +    }
>>> +
>>> +    QLIST_FOREACH(bus, &vdev->qdev.child_bus, sibling) {
>>> +        if (object_dynamic_cast(OBJECT(bus), TYPE_SCSI_BUS)) {
>>> +            return SCSI_BUS(bus);
>>> +        }
>>> +    }
>>> +#endif /* CONFIG_PSERIES */
>>
>> No #ifdefs. This vof.c file is the generic machine independent parts, 
>> so this function should go to spapr_vof.c and maybe exported through 
>> the VOF machine class interface. Pegasos2 has IDE disks so if I want 
>> to later add support for this for that machine I should implement 
>> similar function there and this one here should call the 
>> implementation supplied by the machine not hard code spapr here. So 
>> this should be some generic find block device for device node function 
>> that the machine implements.
>>
> Agreed, I will move this vof_find_vscsi_bus function in spapr_vof.c
> 
>>> +    return NULL;
>>> }
>>>
>>> static uint32_t vof_finddevice(const void *fdt, uint32_t nodeaddr)
>>> @@ -450,6 +528,8 @@ static uint32_t vof_do_open(void *fdt, Vof *vof, 
>>> int offset, const char *path)
>>> {
>>>     uint32_t ret = PROM_ERROR;
>>>     OfInstance *inst = NULL;
>>> +    const char *node_name;
>>> +    MachineState *ms = MACHINE(qdev_get_machine());
>>>
>>>     if (vof->of_instance_last == 0xFFFFFFFF) {
>>>         /* We do not recycle ihandles yet */
>>> @@ -462,13 +542,43 @@ static uint32_t vof_do_open(void *fdt, Vof 
>>> *vof, int offset, const char *path)
>>>     ++vof->of_instance_last;
>>>
>>>     inst->path = g_strdup(path);
>>> +    inst->blk = NULL;
>>> +    inst->pos = 0;
>>>     inst->vty = NULL;
>>>
>>> +    node_name = fdt_get_name(fdt, offset, NULL);
>>> +
>>> +    /*
>>> +     * vSCSI disk open.  The FDT contains only a generic "disk" 
>>> child node (no
>>> +     * srp-lun appended to the path), matching Open Firmware behaviour.
>>> +     * Extract the LUN from the "disk@<hex>" component of the path 
>>> string
>>> +     * and use it to find the corresponding QEMU block backend.
>>> +     */
>>> +    if (node_name && strcmp(node_name, "disk") == 0) {
>>> +        const char *disk_at = strstr(path, "/disk@");
>>> +        const char *endptr;
>>> +        uint64_t srp_lun;
>>> +
>>> +        if (disk_at &&
>>> +            qemu_strtou64(disk_at + 6, &endptr, 16, &srp_lun) == 0) {
>>> +            SCSIBus *sbus = vof_find_vscsi_bus(ms, path);
>>> +
>>> +            if (sbus) {
>>> +                uint32_t target  = (srp_lun >> 56) & 0x3f;
>>> +                uint32_t channel = (srp_lun >> 53) & 0x7;
>>> +                uint32_t lun     = (srp_lun >> 48) & 0x1f;
>>> +                SCSIDevice *sdev = scsi_device_find(sbus, (int)channel,
>>> +                                                    (int)target, 
>>> (int)lun);
>>> +                if (sdev) {
>>> +                    inst->blk = blk_by_dev(sdev);
>>> +                }
>>> +            }
>>> +        }
>>> +    }
>>> +
>>
>> This should be in spapr_vof.c too as it's specific to spapr. Just call 
>> the machine function that returns the blk for the node here. The rest 
>> below seems generic so those are OK to be here in vof.c.
>>
> Will add a new find_blk kind of a callback function in 
> VofMachineIfClass, and move all this code inside that function in 
> spapr_vof.c and just call hook from here.
I agree with Zoltan's suggestion.

While introducing this callback, could we also define the ownership
and lifetime of the returned BlockBackend?

The backend is retained in OfInstance across subsequent firmware
calls. What happens if the associated device is unplugged while
the instance is still open?

Should we hold a reference to the backend until close() or VOF
cleanup?

Also, if the backend lookup fails for a disk node, shouldn't
open() return an error rather than create an instance with
inst->blk set to NULL?

Thanks,
Narayana Murty
>   > Regards,
>> BALATON Zoltan
>>
>>> #ifdef CONFIG_PSERIES
>>> -    const char *node_name = fdt_get_name(fdt, offset, NULL);
>>>     if (node_name && strncmp(node_name, "vty", 3) == 0) {
>>>         uint8_t discard_buf[VOF_VTY_BUF_SIZE];
>>> -        MachineState *ms = MACHINE(qdev_get_machine());
>>>         SpaprMachineState *spapr = SPAPR_MACHINE(ms);
>>>
>>>         if (spapr && spapr->vio_bus) {
>>> @@ -602,6 +712,38 @@ static uint32_t vof_write(Vof *vof, uint32_t 
>>> ihandle, uint32_t buf,
>>>         return PROM_ERROR;
>>>     }
>>>
>>> +    if (inst->blk) {
>>> +        if (bdrv_is_read_only(blk_bs(inst->blk))) {
>>> +            trace_vof_error_write(ihandle);
>>> +            return PROM_ERROR;
>>> +        }
>>> +
>>> +        g_autofree uint8_t *blkbuf = g_malloc(MIN(len, 
>>> (uint32_t)VOF_BLK_BUF_SIZE));
>>> +        uint32_t total = 0;
>>> +
>>> +        while (len > 0) {
>>> +            cb = MIN(len, (uint32_t)VOF_BLK_BUF_SIZE);
>>> +            if (VOF_MEM_READ(buf, blkbuf, cb) != MEMTX_OK) {
>>> +                trace_vof_error_write(ihandle);
>>> +                return PROM_ERROR;
>>> +            }
>>> +            if (blk_pwrite(inst->blk, inst->pos, cb, blkbuf, 0) < 0) {
>>> +                trace_vof_error_write(ihandle);
>>> +                return PROM_ERROR;
>>> +            }
>>> +            inst->pos += cb;
>>> +            buf += cb;
>>> +            len -= cb;
>>> +            total += cb;
>>> +        }
>>> +        if (blk_flush(inst->blk) < 0) {
>>> +            trace_vof_error_write(ihandle);
>>> +            return PROM_ERROR;
>>> +        }
>>> +        trace_vof_write(ihandle, total, "(disk)");
>>> +        return total;
>>> +    }
>>> +
>>> #ifdef CONFIG_PSERIES
>>>     if (inst->vty) {
>>>         uint32_t total_written = 0;
>>> @@ -619,6 +761,7 @@ static uint32_t vof_write(Vof *vof, uint32_t 
>>> ihandle, uint32_t buf,
>>>     }
>>> #endif
>>>
>>> +    uint32_t total_traced = 0;
>>>     for ( ; len > 0; len -= cb) {
>>>         cb = MIN(len, sizeof(tmp) - 1);
>>>         if (VOF_MEM_READ(buf, tmp, cb) != MEMTX_OK) {
>>> @@ -631,9 +774,11 @@ static uint32_t vof_write(Vof *vof, uint32_t 
>>> ihandle, uint32_t buf,
>>>             tmp[cb] = '\0';
>>>             trace_vof_write(ihandle, cb, tmp);
>>>         }
>>> +        buf += cb;
>>> +        total_traced += cb;
>>>     }
>>>
>>> -    return len;
>>> +    return total_traced;
>>> }
>>>
>>> static uint32_t vof_read(Vof *vof, uint32_t ihandle, uint32_t buf,
>>> @@ -647,6 +792,33 @@ static uint32_t vof_read(Vof *vof, uint32_t 
>>> ihandle, uint32_t buf,
>>>         return PROM_ERROR;
>>>     }
>>>
>>> +    if (inst->blk) {
>>> +        g_autofree uint8_t *tmp = g_malloc(MIN(len, 
>>> (uint32_t)VOF_BLK_BUF_SIZE));
>>> +        uint32_t total = 0;
>>> +
>>> +        while (len > 0) {
>>> +            unsigned cb = MIN(len, (uint32_t)VOF_BLK_BUF_SIZE);
>>> +            int ret = blk_pread(inst->blk, inst->pos, cb, tmp, 0);
>>> +            if (ret < 0) {
>>> +                trace_vof_error_read(ihandle);
>>> +                return PROM_ERROR;
>>> +            }
>>> +
>>> +            if (VOF_MEM_WRITE(buf, tmp, cb) != MEMTX_OK) {
>>> +                trace_vof_error_read(ihandle);
>>> +                return PROM_ERROR;
>>> +            }
>>> +
>>> +            inst->pos += cb;
>>> +            buf += cb;
>>> +            len -= cb;
>>> +            total += cb;
>>> +        }
>>> +
>>> +        trace_vof_read(ihandle, total, "(disk)");
>>> +        return total;
>>> +    }
>>> +
>>> #ifdef CONFIG_PSERIES
>>>     if (inst->vty) {
>>>         uint8_t tmp[VOF_VTY_BUF_SIZE];
>>> @@ -676,6 +848,41 @@ static uint32_t vof_read(Vof *vof, uint32_t 
>>> ihandle, uint32_t buf,
>>>     return 0;
>>> }
>>>
>>> +static uint32_t vof_seek(Vof *vof, uint32_t ihandle, uint32_t pos_hi,
>>> +                         uint32_t pos_lo)
>>> +{
>>> +    OfInstance *inst = (OfInstance *)
>>> +        g_hash_table_lookup(vof->of_instances, 
>>> GINT_TO_POINTER(ihandle));
>>> +    uint64_t pos = ((uint64_t)pos_hi << 32) | pos_lo;
>>> +
>>> +    if (!inst) {
>>> +        trace_vof_error_seek(ihandle);
>>> +        return PROM_ERROR;
>>> +    }
>>> +
>>> +    if (inst->blk) {
>>> +        int64_t size = blk_getlength(inst->blk);
>>> +
>>> +        if (size < 0) {
>>> +            trace_vof_error_seek(ihandle);
>>> +            return PROM_ERROR;
>>> +        }
>>> +
>>> +        if (pos > (uint64_t)size) {
>>> +            trace_vof_error_seek(ihandle);
>>> +            return PROM_ERROR;
>>> +        }
>>> +
>>> +        inst->pos = pos;
>>> +        trace_vof_seek(ihandle, pos);
>>> +        return 0;
>>> +    }
>>> +
>>> +    /* VTY and other devices don't support seek */
>>> +    trace_vof_error_seek(ihandle);
>>> +    return PROM_ERROR;
>>> +}
>>> +
>>> static void vof_claimed_dump(GArray *claimed)
>>> {
>>>     int i;
>>> @@ -986,6 +1193,8 @@ static uint32_t vof_client_handle(MachineState 
>>> *ms, void *fdt, Vof *vof,
>>>         ret = vof_package_to_path(fdt, args[0], args[1], args[2]);
>>>     } else if (cmpserv("instance-to-path", 3, 1)) {
>>>         ret = vof_instance_to_path(fdt, vof, args[0], args[1], args[2]);
>>> +    } else if (cmpserv("seek", 3, 1)) {
>>> +        ret = vof_seek(vof, args[0], args[1], args[2]);
>>>     } else if (cmpserv("write", 3, 1)) {
>>>         ret = vof_write(vof, args[0], args[1], args[2]);
>>>     } else if (cmpserv("read", 3, 1)) {
>>>
>>
> Regards,
> Utkarsh
> 


