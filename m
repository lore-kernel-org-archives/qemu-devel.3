Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE14606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=fAc+RLwr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaedz-0003J6-4H; Mon, 07 Dec 2026 14:45:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xaedr-0003Ih-Iq; Mon, 07 Dec 2026 14:44:56 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jrossi@linux.ibm.com>)
 id 1xaedo-000879-S5; Mon, 07 Dec 2026 14:44:54 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7JVNtO3016380; Mon, 7 Dec 2026 19:44:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=zX7q4i
 UeEE+d3HhwvX7gus1g7C0r9PESNm45uDChoJ4=; b=fAc+RLwr7K2372DHFgIs9T
 1ZdYQp2nV7h3uU4OZ7QTXI81YzIaB1S70NK68W9ey2Pr6dR5s8LITShNbrygadDB
 +X3HvVRvTDVfgwAF1zVPbvNLW83TZEXkR4YPbHIlZnRV2rWIcT1d8g4ibPZ/qNTA
 Gwr2qtcPEp57qedYmgrRdmXND0iV+SAexyST09P/cAJ+vrN4og7zpDgmBHkgQ8b+
 rpP7+q4YjP8tJU7EKN6GMoFi0qtvgCBqqg9l9PN/YKKuMUSo2r2ZJHxB2eeLbUnQ
 iA1tZEE9SSKg8rHoaS8oiUXxUdxYQ9Nmbi9MSPtK1McSQ0uGkYc6EboUFeZX3jOw
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92cah4d-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 19:44:42 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7JYLgU2906839; Mon, 7 Dec 2026 19:44:42 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcvxpq71b-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 19:44:42 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com
 [10.241.53.100])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B7JifWr29098636
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 7 Dec 2026 19:44:41 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id F13F358068;
 Mon,  7 Dec 2026 19:44:40 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 317675806F;
 Mon,  7 Dec 2026 19:44:40 +0000 (GMT)
Received: from [9.61.87.126] (unknown [9.61.87.126])
 by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTPS;
 Mon,  7 Dec 2026 19:44:40 +0000 (GMT)
Message-ID: <ce9769d1-6161-40e1-88bb-c623907f765c@linux.ibm.com>
Date: Mon, 7 Dec 2026 14:44:39 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/4] s390/ipl: Validate boot certificates during
 migration
To: Zhuoying Cai <zycai@linux.ibm.com>, qemu-s390x@nongnu.org,
 qemu-devel@nongnu.org
Cc: borntraeger@linux.ibm.com, jdaley@linux.ibm.com, pasic@linux.ibm.com,
 farman@linux.ibm.com, mjrosato@linux.ibm.com,
 richard.henderson@linaro.org, iii@linux.ibm.com, david@kernel.org,
 cohuck@redhat.com, walling@linux.ibm.com, jjherne@linux.ibm.com
References: <20261202200028.81527-1-zycai@linux.ibm.com>
 <20261202200028.81527-4-zycai@linux.ibm.com>
Content-Language: en-US
From: Jared Rossi <jrossi@linux.ibm.com>
In-Reply-To: <20261202200028.81527-4-zycai@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b170caa cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=ON_pKTdCHUb8A2OkEAgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 3wStsk2Uo4_iTVFyDjFbnbG-N2koOs7m
X-Proofpoint-GUID: 3wStsk2Uo4_iTVFyDjFbnbG-N2koOs7m
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NyBTYWx0ZWRfX6n4sLOGUqgNV
 OKm31hsfK9kXRgiMUIbF0v8WZw/jK46qCo+L1O0KQh7KXoBIptgo9AqHYnRuaxevR9B0HhtdsAd
 nHMLH5o7VhqsS0svCzk9p0VPMpF4gT0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NyBTYWx0ZWRfX/3jzRKC56LYa
 HXhTrreLi/Q/h8Lo3yyaW4xdLIgsloGOTVwPBo6EDlU/0ldjotI4IRy+ZCZcl7kJuVByCEG9Vt/
 upv0Ot7g1mCicNu0WSnh/spfcqWBo6IZw3dOZsk99+1Yn9W24NC+nxIViUuIy+lJOlfOa5/E2IT
 XhPF+LGYpVlm4033IZ7kFrnye5Jv9mBSgiG3JEMbHzKJvAPgR1Ev0wQD3nn+4EuuZYDmPe6kBLU
 JNVh2vaTFgRourowsBBBouCshZ+IcAx8qSCFI+3aATujWQ9EoAdhK5Mo8xKN1WYV7R/ruOXMLgX
 GB+LA5QfkLjPM/0zdlNBNge9LlS8VC8Mc/nmJ01ltQIrjuEDb3vtQXcfJS0RPoyWDvhHW/+D6K8
 7Rd8vP72ehup8okotEHKTZteUI9xWy2YHK6w5Zxtx2jFhlNedAHpNtiVSy+oUw8twqAPjvt/VGV
 S6EGPYZZqqX0DKbAp6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1011 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070067
Received-SPF: pass client-ip=148.163.158.5; envelope-from=jrossi@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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



On 12/2/26 3:00 PM, Zhuoying Cai wrote:
> Add a VMState subsection that serializes the name and SHA-256
> fingerprint of each certificate used during verification on source.
> The destination validates them against its local certificate store.
>
> In secure boot mode migration is aborted if any certificate is missing;
> in audit mode a warning is issued and migration continues.
>
> Move certificate store initialization to s390_ipl_realize() so it is
> available before migration state is loaded.
>
> Signed-off-by: Zhuoying Cai <zycai@linux.ibm.com>
> ---
>   hw/s390x/cert-store.c |  34 ++++++++++++++
>   hw/s390x/cert-store.h |   3 ++
>   hw/s390x/ipl.c        | 107 ++++++++++++++++++++++++++++++++++++++++--
>   3 files changed, 141 insertions(+), 3 deletions(-)
>
> diff --git a/hw/s390x/cert-store.c b/hw/s390x/cert-store.c
> index d07405b1dd..9b3cd29bd8 100644
> --- a/hw/s390x/cert-store.c
> +++ b/hw/s390x/cert-store.c
> @@ -267,3 +267,37 @@ void s390_ipl_cert_store_reset(S390IPLCertificateStore *cert_store)
>           cert_store->certs[i].used = false;
>       }
>   }
> +
> +uint16_t s390_ipl_cert_store_used_count(const S390IPLCertificateStore *cert_store)
> +{
> +    uint16_t count = 0;
> +
> +    if (!cert_store) {
> +        return 0;
> +    }
> +
> +    for (int i = 0; i < cert_store->count; i++) {
> +        if (cert_store->certs[i].used) {
> +            count++;
> +        }
> +    }
> +
> +    return count;
> +}
> +
> +int s390_ipl_cert_store_find_fingerprint(const S390IPLCertificateStore *cert_store,
> +                                         const uint8_t *fingerprint)
> +{
> +    if (!cert_store) {
> +        return -1;
> +    }
> +
> +    for (int i = 0; i < cert_store->count; i++) {
> +        if (memcmp(cert_store->certs[i].fingerprint, fingerprint,
> +                   QCRYPTO_HASH_DIGEST_LEN_SHA256) == 0) {
> +            return i;
> +        }
> +    }
> +
> +    return -1;
> +}
> diff --git a/hw/s390x/cert-store.h b/hw/s390x/cert-store.h
> index 658bae8a5f..17b637b47e 100644
> --- a/hw/s390x/cert-store.h
> +++ b/hw/s390x/cert-store.h
> @@ -37,5 +37,8 @@ typedef struct S390IPLCertificateStore S390IPLCertificateStore;
>   
>   void s390_ipl_create_cert_store(S390IPLCertificateStore *cert_store);
>   void s390_ipl_cert_store_reset(S390IPLCertificateStore *cert_store);
> +uint16_t s390_ipl_cert_store_used_count(const S390IPLCertificateStore *cert_store);
> +int s390_ipl_cert_store_find_fingerprint(const S390IPLCertificateStore *cert_store,
> +                                         const uint8_t *fingerprint);
>   
>   #endif
> diff --git a/hw/s390x/ipl.c b/hw/s390x/ipl.c
> index 5dce0f1270..a6c272755d 100644
> --- a/hw/s390x/ipl.c
> +++ b/hw/s390x/ipl.c
> @@ -39,6 +39,8 @@
>   #include "qemu/ctype.h"
>   #include "standard-headers/linux/virtio_ids.h"
>   #include "cert-store.h"
> +#include "migration/qemu-file-types.h"
> +#include "migration/vmstate.h"
>   
>   #define KERN_IMAGE_START                0x010000UL
>   #define LINUX_MAGIC_ADDR                0x010008UL
> @@ -85,6 +87,101 @@ static const VMStateDescription vmstate_iplb = {
>       }
>   };
>   
> +static bool s390_secure_boot_enabled(void);
> +
> +static bool load_ipl_cert_store(QEMUFile *f, void *pv, size_t size,
> +                                const VMStateField *field, Error **errp)
> +{
> +    S390IPLState *ipl = pv;
> +    uint16_t count;
> +    uint8_t ebcdic_name[CERT_NAME_MAX_LEN];
> +    uint8_t fp[QCRYPTO_HASH_DIGEST_LEN_SHA256];
> +    char ascii_name[CERT_NAME_MAX_LEN + 1];
> +    int idx;
> +
> +    count = qemu_get_be16(f);

Perhaps also check that ipl->cert_store.count != 0?

Because certificates are not strictly required in audit mode, it is
possible to migrate from a source with certificates to a destination with
an empty cert directory.  This will produce the appropriate audit warning
about the missing certificates, but it will cause an error during reboot
due to the cert-store having previously initialized but now showing an
empty VCSSB.

This could be resolved either by blocking the migration when the source has
populated the cert-store and are no certificates at all on the destination,
or by making the empty VCSSB non-fatal in audit mode.

> +
> +    for (uint16_t i = 0; i < count; i++) {
> +        qemu_get_buffer(f, ebcdic_name, CERT_NAME_MAX_LEN);
> +        qemu_get_buffer(f, fp, QCRYPTO_HASH_DIGEST_LEN_SHA256);
> +
> +        idx = s390_ipl_cert_store_find_fingerprint(&ipl->cert_store, fp);
> +        if (idx >= 0) {
> +            ipl->cert_store.certs[idx].used = true;
> +            continue;
> +        }
> +
> +        /* convert EBCDIC name back to ASCII and null-terminate */
> +        ascii_put((uint8_t *)ascii_name, (char *)ebcdic_name, CERT_NAME_MAX_LEN);
> +        ascii_name[CERT_NAME_MAX_LEN] = '\0';
> +
> +        /* strip right-padded spaces */
> +        g_strstrip(ascii_name);
> +
> +        if (s390_secure_boot_enabled()) {
> +            error_setg(errp,
> +                       "Secure IPL migration blocked: destination host lacks an "
> +                       "identical boot certificate for '%s'", ascii_name);
> +            return false;
> +        }
> +
> +        warn_report("Secure IPL migration: destination host lacks boot "
> +                    "certificate for '%s' in Audit Mode", ascii_name);
> +    }
> +
> +    return true;
> +}
> +
> +static bool save_ipl_cert_store(QEMUFile *f, void *pv, size_t size,
> +                                const VMStateField *field, JSONWriter *vmdesc,
> +                                Error **errp)
> +{
> +    S390IPLState *ipl = pv;
> +    uint16_t used_count;
> +
> +    used_count = s390_ipl_cert_store_used_count(&ipl->cert_store);
> +
> +    qemu_put_be16(f, used_count);
> +    for (int i = 0; i < ipl->cert_store.count; i++) {
> +        if (ipl->cert_store.certs[i].used) {
> +            /* write the certificate name and SHA256 fingerprint */
> +            qemu_put_buffer(f, ipl->cert_store.certs[i].name, CERT_NAME_MAX_LEN);
> +            qemu_put_buffer(f, ipl->cert_store.certs[i].fingerprint,
> +                            QCRYPTO_HASH_DIGEST_LEN_SHA256);
> +        }
> +    }
> +
> +    return true;
> +}
> +
> +static const VMStateInfo vmstate_info_ipl_cert_store = {
> +    .name = "ipl_cert_store",
> +    .load  = load_ipl_cert_store,
> +    .save  = save_ipl_cert_store,
> +};
> +
> +static bool ipl_cert_store_needed(void *opaque)
> +{
> +    S390IPLState *ipl = opaque;
> +
> +    return s390_ipl_cert_store_used_count(&ipl->cert_store) > 0;
> +}
> +
> +static const VMStateDescription vmstate_ipl_cert_store = {
> +    .name = "ipl/cert_store",
> +    .version_id = 1,
> +    .minimum_version_id = 1,
> +    .needed = ipl_cert_store_needed,
> +    .fields = (const VMStateField[]) {
> +        {
> +            .name  = "cert_fingerprints",
> +            .info  = &vmstate_info_ipl_cert_store,
> +            .flags = VMS_SINGLE | VMS_NO_STATE,
> +        },
> +        VMSTATE_END_OF_LIST()
> +    }
> +};
> +
>   static const VMStateDescription vmstate_ipl = {
>       .name = "ipl",
>       .version_id = 0,
> @@ -98,7 +195,11 @@ static const VMStateDescription vmstate_ipl = {
>           VMSTATE_UINT8(ssid, S390IPLState),
>           VMSTATE_UINT16(devno, S390IPLState),
>           VMSTATE_END_OF_LIST()
> -     }
> +     },
> +    .subsections = (const VMStateDescription * const []) {
> +        &vmstate_ipl_cert_store,
> +        NULL
> +    }
>   };
>   
>   static S390IPLState *get_ipl_device(void)
> @@ -286,6 +387,8 @@ static void s390_ipl_realize(DeviceState *dev, Error **errp)
>        * TODO: there should be a better way to do this.
>        */
>       qemu_register_reset(resettable_cold_reset_fn, dev);
> +
> +    s390_ipl_create_cert_store(&ipl->cert_store);
>   }
>   
>   static const Property s390_ipl_properties[] = {
> @@ -914,8 +1017,6 @@ void s390_ipl_prepare_cpu(S390CPU *cpu)
>       cpu->env.psw.addr = ipl->start_addr;
>       cpu->env.psw.mask = IPL_PSW_MASK;
>   
> -    s390_ipl_create_cert_store(&ipl->cert_store);
> -
>       if (!ipl->kernel || ipl->iplb_valid) {
>           cpu->env.psw.addr = ipl->bios_start_addr;
>           if (!ipl->iplb_valid) {


