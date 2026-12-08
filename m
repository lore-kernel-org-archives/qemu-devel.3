Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44658606A33B
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=cZmTioZS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xawql-0002Ym-KX; Tue, 08 Dec 2026 10:11:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xawqi-0002X6-OW; Tue, 08 Dec 2026 10:11:25 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <zycai@linux.ibm.com>)
 id 1xawqg-0005Q2-Eb; Tue, 08 Dec 2026 10:11:24 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8F07Mb1166928; Tue, 8 Dec 2026 15:11:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=khINEO
 Gh3LiQvddk1GJNp1nVEMudRanJXMMMJRVciJk=; b=cZmTioZSNQ4JsO85oJkRSj
 YLQwMDRF2hmfFEmU7U8ElLYN3y/t/83bxr9YjsdwsA10xQ2QWLV/uVWpdwJauZFK
 W5VOifFd+0c6q4WFh5i8dziBE3BigXL5a4fEvEYUH7aaxNDYSTNkV3zGc7/HTrio
 f7V5BeV4BwjTtCGPQFJcsZdcmIcBWDTdnXdHwYmsmh4z/6iMRyueEUzw4FdRINMt
 oW/0BaBklTa7L53H5CDMWwNf/HTvUSMNoEeOvIc9nbLqqSFmgc9ON2jFcUEqxrcJ
 SuIVsonan/t/qbpV4jQ6dAOFIoBDRUDYEr90C/PfNB7tm4ACm5LflxwuMW5B9vDw
 ==
Received: from ppma21.wdc07v.mail.ibm.com
 (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jcab3xnws-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 15:11:16 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8EnIBP1512317; Tue, 8 Dec 2026 15:11:15 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
 by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jee2819qh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 15:11:15 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B8FBEBk30081612
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 8 Dec 2026 15:11:14 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 672425803F;
 Tue,  8 Dec 2026 15:11:14 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 827E958064;
 Tue,  8 Dec 2026 15:11:13 +0000 (GMT)
Received: from [9.61.94.82] (unknown [9.61.94.82])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  8 Dec 2026 15:11:13 +0000 (GMT)
Message-ID: <658bc00b-8e50-404e-8b39-59401d21331e@linux.ibm.com>
Date: Tue, 8 Dec 2026 10:11:13 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/4] s390/ipl: Validate boot certificates during
 migration
To: Jared Rossi <jrossi@linux.ibm.com>, qemu-s390x@nongnu.org,
 qemu-devel@nongnu.org
Cc: borntraeger@linux.ibm.com, jdaley@linux.ibm.com, pasic@linux.ibm.com,
 farman@linux.ibm.com, mjrosato@linux.ibm.com,
 richard.henderson@linaro.org, iii@linux.ibm.com, david@kernel.org,
 cohuck@redhat.com, walling@linux.ibm.com, jjherne@linux.ibm.com
References: <20261202200028.81527-1-zycai@linux.ibm.com>
 <20261202200028.81527-4-zycai@linux.ibm.com>
 <ce9769d1-6161-40e1-88bb-c623907f765c@linux.ibm.com>
Content-Language: en-US
From: Zhuoying Cai <zycai@linux.ibm.com>
In-Reply-To: <ce9769d1-6161-40e1-88bb-c623907f765c@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfXxuhyl4/zH6ek
 OwLqeKO5n4CHwEedFSinQ6uUTK4x7kFUGSu/hYA5zBf96QHma0k8touHW+EmxA7XfuYs4ge8UOj
 3YUgUIlB7GgYbeAR6T2IXm/sbtkJqvD82uXlAxbsLbg8XKJQ0cgIzJ9r+xqAgtwQt1plpksVAXu
 Mng122JJ+siCjUu5+nMsB3ZVwghAryui10ajbh6uic69Y7EeASj0FB1yB0GUcBRB/tYj7IS8voB
 bIy4pySawlYZMNm34HFlmJFsDE9XfD7VAUdgiR6Zccxq6LC5a+Bc0SnI+IzwxltpioUUwVLiV42
 ZB6WlfFcqxed+ku7ZA5NqLresXQIizXWFcXv/Q1pRsag1Tq5zAqGWD5ePJmN5pxNCN0ItuwC/yB
 E/xTPfDOYA1pDXJTMgP2EYLfJVC7NSo9CJvpeq4mLNAxT9PxMKAhEn3C/vfE3gPjoig/lFM/5TA
 7wA/34WMr6Jm5tywpYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MiBTYWx0ZWRfX25dB82GAxkqA
 wAaKXQwHE+hZwt2MFLEOHDlKjjueo0UwOhoPkeY4xyYarW6pGS2PbQMmEAWRm2aZ9ef53pOUpKT
 VerSkmbR5yrBDz2ypFfhD8mZdZuu5GU=
X-Proofpoint-GUID: n6kXPjsJdvdmubg2Nh8-mXqd9S7pexG4
X-Authority-Analysis: v=2.4 cv=IsKL47/g c=1 sm=1 tr=0 ts=6b181e14 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VnNF1IyMAAAA:8
 a=bceMZqgaEKbgXoyPewMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: n6kXPjsJdvdmubg2Nh8-mXqd9S7pexG4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0 lowpriorityscore=0
 adultscore=0 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080052
Received-SPF: pass client-ip=148.163.156.1; envelope-from=zycai@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 2:44 PM, Jared Rossi wrote:
> 
> 
> On 12/2/26 3:00 PM, Zhuoying Cai wrote:
>> Add a VMState subsection that serializes the name and SHA-256
>> fingerprint of each certificate used during verification on source.
>> The destination validates them against its local certificate store.
>>
>> In secure boot mode migration is aborted if any certificate is missing;
>> in audit mode a warning is issued and migration continues.
>>
>> Move certificate store initialization to s390_ipl_realize() so it is
>> available before migration state is loaded.
>>
>> Signed-off-by: Zhuoying Cai <zycai@linux.ibm.com>
>> ---
>>   hw/s390x/cert-store.c |  34 ++++++++++++++
>>   hw/s390x/cert-store.h |   3 ++
>>   hw/s390x/ipl.c        | 107 ++++++++++++++++++++++++++++++++++++++++--
>>   3 files changed, 141 insertions(+), 3 deletions(-)
>>
>> diff --git a/hw/s390x/cert-store.c b/hw/s390x/cert-store.c
>> index d07405b1dd..9b3cd29bd8 100644
>> --- a/hw/s390x/cert-store.c
>> +++ b/hw/s390x/cert-store.c
>> @@ -267,3 +267,37 @@ void s390_ipl_cert_store_reset(S390IPLCertificateStore *cert_store)
>>           cert_store->certs[i].used = false;
>>       }
>>   }
>> +
>> +uint16_t s390_ipl_cert_store_used_count(const S390IPLCertificateStore *cert_store)
>> +{
>> +    uint16_t count = 0;
>> +
>> +    if (!cert_store) {
>> +        return 0;
>> +    }
>> +
>> +    for (int i = 0; i < cert_store->count; i++) {
>> +        if (cert_store->certs[i].used) {
>> +            count++;
>> +        }
>> +    }
>> +
>> +    return count;
>> +}
>> +
>> +int s390_ipl_cert_store_find_fingerprint(const S390IPLCertificateStore *cert_store,
>> +                                         const uint8_t *fingerprint)
>> +{
>> +    if (!cert_store) {
>> +        return -1;
>> +    }
>> +
>> +    for (int i = 0; i < cert_store->count; i++) {
>> +        if (memcmp(cert_store->certs[i].fingerprint, fingerprint,
>> +                   QCRYPTO_HASH_DIGEST_LEN_SHA256) == 0) {
>> +            return i;
>> +        }
>> +    }
>> +
>> +    return -1;
>> +}
>> diff --git a/hw/s390x/cert-store.h b/hw/s390x/cert-store.h
>> index 658bae8a5f..17b637b47e 100644
>> --- a/hw/s390x/cert-store.h
>> +++ b/hw/s390x/cert-store.h
>> @@ -37,5 +37,8 @@ typedef struct S390IPLCertificateStore S390IPLCertificateStore;
>>   
>>   void s390_ipl_create_cert_store(S390IPLCertificateStore *cert_store);
>>   void s390_ipl_cert_store_reset(S390IPLCertificateStore *cert_store);
>> +uint16_t s390_ipl_cert_store_used_count(const S390IPLCertificateStore *cert_store);
>> +int s390_ipl_cert_store_find_fingerprint(const S390IPLCertificateStore *cert_store,
>> +                                         const uint8_t *fingerprint);
>>   
>>   #endif
>> diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
>> index 5dce0f1270..a6c272755d 100644
>> --- a/hw/s390x/ipl.c
>> +++ b/hw/s390x/ipl.c
>> @@ -39,6 +39,8 @@
>>   #include "qemu/ctype.h"
>>   #include "standard-headers/linux/virtio_ids.h"
>>   #include "cert-store.h"
>> +#include "migration/qemu-file-types.h"
>> +#include "migration/vmstate.h"
>>   
>>   #define KERN_IMAGE_START                0x010000UL
>>   #define LINUX_MAGIC_ADDR                0x010008UL
>> @@ -85,6 +87,101 @@ static const VMStateDescription vmstate_iplb = {
>>       }
>>   };
>>   
>> +static bool s390_secure_boot_enabled(void);
>> +
>> +static bool load_ipl_cert_store(QEMUFile *f, void *pv, size_t size,
>> +                                const VMStateField *field, Error **errp)
>> +{
>> +    S390IPLState *ipl = pv;
>> +    uint16_t count;
>> +    uint8_t ebcdic_name[CERT_NAME_MAX_LEN];
>> +    uint8_t fp[QCRYPTO_HASH_DIGEST_LEN_SHA256];
>> +    char ascii_name[CERT_NAME_MAX_LEN + 1];
>> +    int idx;
>> +
>> +    count = qemu_get_be16(f);
> 
> Perhaps also check that ipl->cert_store.count != 0?
> 
> Because certificates are not strictly required in audit mode, it is
> possible to migrate from a source with certificates to a destination with
> an empty cert directory.  This will produce the appropriate audit warning
> about the missing certificates, but it will cause an error during reboot
> due to the cert-store having previously initialized but now showing an
> empty VCSSB.
> 
> This could be resolved either by blocking the migration when the source has
> populated the cert-store and are no certificates at all on the destination,
> or by making the empty VCSSB non-fatal in audit mode.
> 

Thanks for the feedback.

I checked this scenario and the reboot actually succeeds.

During reboot, QEMU uses the destination host configuration. Since the
destination has secure-boot=off and an empty cert directory, it runs in
normal mode:

qemu-system-s390x ... \
-machine
s390-ccw-virtio,accel=kvm,usb=off,dump-guest-core=off,secure-boot=off \
...  \
-monitor unix:/tmp/qemu-dst.sock,server,nowait \
-incoming tcp:...:4444 -S
qemu-system-s390x: warning: Secure IPL migration: destination host lacks
boot certificate for 'test-cert.pem' in Audit Mode
qemu-system-s390x: warning: Secure IPL migration: destination host lacks
boot certificate for 'cert.pem' in Audit Mode

[root@localhost ~]# reboot
[root@localhost ~]#
...
[  376.030407] systemd-shutdown[1]: Rebooting.
LOADPARM=[        ]

Using virtio-blk.
Using SCSI scheme.
........

However, this reveals a different issue: the boot modes between the
source (audit mode) and destination (normal mode) are different, which
is something we should prevent.

Checking ipl->cert_store.count != 0 would prevent the boot mode
difference. I’ll update this in the next version.

>> +
>> +    for (uint16_t i = 0; i < count; i++) {
>> +        qemu_get_buffer(f, ebcdic_name, CERT_NAME_MAX_LEN);
>> +        qemu_get_buffer(f, fp, QCRYPTO_HASH_DIGEST_LEN_SHA256);
>> +
>> +        idx = s390_ipl_cert_store_find_fingerprint(&ipl->cert_store, fp);
>> +        if (idx >= 0) {
>> +            ipl->cert_store.certs[idx].used = true;
>> +            continue;
>> +        }
>> +
>> +        /* convert EBCDIC name back to ASCII and null-terminate */
>> +        ascii_put((uint8_t *)ascii_name, (char *)ebcdic_name, CERT_NAME_MAX_LEN);
>> +        ascii_name[CERT_NAME_MAX_LEN] = '\0';
>> +
>> +        /* strip right-padded spaces */
>> +        g_strstrip(ascii_name);
>> +
>> +        if (s390_secure_boot_enabled()) {
>> +            error_setg(errp,
>> +                       "Secure IPL migration blocked: destination host lacks an "
>> +                       "identical boot certificate for '%s'", ascii_name);
>> +            return false;
>> +        }
>> +
>> +        warn_report("Secure IPL migration: destination host lacks boot "
>> +                    "certificate for '%s' in Audit Mode", ascii_name);
>> +    }
>> +
>> +    return true;
>> +}
>> +
>> +static bool save_ipl_cert_store(QEMUFile *f, void *pv, size_t size,
>> +                                const VMStateField *field, JSONWriter *vmdesc,
>> +                                Error **errp)
>> +{
>> +    S390IPLState *ipl = pv;
>> +    uint16_t used_count;
>> +
>> +    used_count = s390_ipl_cert_store_used_count(&ipl->cert_store);
>> +
>> +    qemu_put_be16(f, used_count);
>> +    for (int i = 0; i < ipl->cert_store.count; i++) {
>> +        if (ipl->cert_store.certs[i].used) {
>> +            /* write the certificate name and SHA256 fingerprint */
>> +            qemu_put_buffer(f, ipl->cert_store.certs[i].name, CERT_NAME_MAX_LEN);
>> +            qemu_put_buffer(f, ipl->cert_store.certs[i].fingerprint,
>> +                            QCRYPTO_HASH_DIGEST_LEN_SHA256);
>> +        }
>> +    }
>> +
>> +    return true;
>> +}
>> +
>> +static const VMStateInfo vmstate_info_ipl_cert_store = {
>> +    .name = "ipl_cert_store",
>> +    .load  = load_ipl_cert_store,
>> +    .save  = save_ipl_cert_store,
>> +};
>> +
>> +static bool ipl_cert_store_needed(void *opaque)
>> +{
>> +    S390IPLState *ipl = opaque;
>> +
>> +    return s390_ipl_cert_store_used_count(&ipl->cert_store) > 0;
>> +}
>> +
>> +static const VMStateDescription vmstate_ipl_cert_store = {
>> +    .name = "ipl/cert_store",
>> +    .version_id = 1,
>> +    .minimum_version_id = 1,
>> +    .needed = ipl_cert_store_needed,
>> +    .fields = (const VMStateField[]) {
>> +        {
>> +            .name  = "cert_fingerprints",
>> +            .info  = &vmstate_info_ipl_cert_store,
>> +            .flags = VMS_SINGLE | VMS_NO_STATE,
>> +        },
>> +        VMSTATE_END_OF_LIST()
>> +    }
>> +};
>> +
>>   static const VMStateDescription vmstate_ipl = {
>>       .name = "ipl",
>>       .version_id = 0,
>> @@ -98,7 +195,11 @@ static const VMStateDescription vmstate_ipl = {
>>           VMSTATE_UINT8(ssid, S390IPLState),
>>           VMSTATE_UINT16(devno, S390IPLState),
>>           VMSTATE_END_OF_LIST()
>> -     }
>> +     },
>> +    .subsections = (const VMStateDescription * const []) {
>> +        &vmstate_ipl_cert_store,
>> +        NULL
>> +    }
>>   };
>>   
>>   static S390IPLState *get_ipl_device(void)
>> @@ -286,6 +387,8 @@ static void s390_ipl_realize(DeviceState *dev, Error **errp)
>>        * TODO: there should be a better way to do this.
>>        */
>>       qemu_register_reset(resettable_cold_reset_fn, dev);
>> +
>> +    s390_ipl_create_cert_store(&ipl->cert_store);
>>   }
>>   
>>   static const Property s390_ipl_properties[] = {
>> @@ -914,8 +1017,6 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
>>       cpu->env.psw.addr = ipl->start_addr;
>>       cpu->env.psw.mask = IPL_PSW_MASK;
>>   
>> -    s390_ipl_create_cert_store(&ipl->cert_store);
>> -
>>       if (!ipl->kernel || ipl->iplb_valid) {
>>           cpu->env.psw.addr = ipl->bios_start_addr;
>>           if (!ipl->iplb_valid) {
> 


