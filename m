Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E95C606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EdqeIqKa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZA5W-0001we-9i; Thu, 03 Dec 2026 11:55:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xZA53-0001vS-SM
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 11:54:50 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xZA52-0000km-1S
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 11:54:49 -0500
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3G4aqO3848030
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 16:54:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=MdbKIh
 jweqpfN7IHZvP1B2bUbVIpervYOqlgpnhBLUo=; b=EdqeIqKaJ/vAnztkrVYXFd
 koeKRqJSewtU4AqGtUBO9fZ6vYIBh1g16i0Lsi+Xg0zIecFTxE2fAb/TbHQ2Mq/Z
 2hGV+rTq85nxn5cEM8zmNSQAa8QUAAGXPkempA/2HTzrSh3Ip3DwLMIwAsCeqgXc
 Kk9k84GqvOM3zFMNm9vJeiCkPmpPzTe63L0oN6zKw+nhm7cCxe9rx6Gq3QuiyaYa
 lQRrIU/6wUbXiNUCDd+aISL0vq3Q3vC8jgO8SyHRvOYK2rrqNLf8sGnSncztoghU
 fMB7L4W6lAUonCjyJ2T1/8HrPDEd4ofXg8mzlU0ZIF/Y+cB5sEZMiCBhcq3d6r5w
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp6813b-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 16:54:45 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3Fp1iw016863; Thu, 3 Dec 2026 16:54:44 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajsf2ke-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 16:54:44 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B3Gsi0J8323862
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 3 Dec 2026 16:54:44 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EC6C65805A;
 Thu,  3 Dec 2026 16:54:43 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B25595803F;
 Thu,  3 Dec 2026 16:54:43 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  3 Dec 2026 16:54:43 +0000 (GMT)
Message-ID: <ff8349cc-5d62-4001-9d2e-d97b0409beda@linux.ibm.com>
Date: Thu, 3 Dec 2026 11:54:43 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] hw/tpm/tpm_tis_isa: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
 <20261130-b4-tpm-resettable-v1-2-8222931a1f92@gmail.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-2-8222931a1f92@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: Mq7qyfKH3Q5lmTNu0i9f032vhRfQklQ4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfXwltMLuRDQeUi
 RcgHbKtqQNuh8gx4cfWrrpZm3/Yd0QF6+o9eH29QSqSg9+x4KQOrZdqUEPHBRG/NQLudqXCCuS6
 81TwLMxtcEaCyzk/VeN0ikXk6SMOn3k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfXybi3KzVqt+9z
 QgKTm/iuMOC1urusuc3AGKbm2PdKCd2h3kifNN6aC3QpbosiN/1xiN8O9j04T2hTskxT8VQUWv9
 z9fr1QfAVR2onsr9JIaDmKKWrdKDxLXKvU8fEoycVKTQJ3mgaz5Q9cp5TY2DrCGtZTSG3bHaG8w
 fSn89lEedQousERDK888DMpYzr3VHyueSe0ZeiiySwJBHEJbAxQUXe2pbJK+WIMhMOjQp4lLLS9
 D8Coi6bxrKs6+j4rms/U75H3vqxAHWLOp96zTvII6Fr1KmIY3H+cXuYgokKIYBYcreCge9A8Llq
 qQng3zZl8m/bqS40l33+39BdlNVMI5dxHXJYIw6H+7cMsfqcvHQ3Sw9+SNNVV3lPjop9XL7Wf6U
 6GpbHmlSV9HQROnUBRjvlwf8mkJFX2ntCu5graWFyCENo8xD41LPT3KfsjHY1QifCYOzEjrdoZj
 hIhkfosJDt09ISMEiQQ==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b119ed5 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=vT_QBE-bOq0uYNqFOzsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Igh0Ch5Lk-IiRbISccFNZrLvZ2b0m8v1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030066
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 5:59 AM, Oscar Alejandro Sánchez Lucero wrote:
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> tpm_tis_isa_reset_hold().
> 
> Also drop the void return statement on tpm_tis_reset().
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>

> ---
>   hw/tpm/tpm_tis_isa.c | 9 +++++----
>   1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/hw/tpm/tpm_tis_isa.c b/hw/tpm/tpm_tis_isa.c
> index da3a932..7780388 100644
> --- a/hw/tpm/tpm_tis_isa.c
> +++ b/hw/tpm/tpm_tis_isa.c
> @@ -83,12 +83,12 @@ static enum TPMVersion tpm_tis_isa_get_tpm_version(TPMIf *ti)
>       return tpm_tis_get_tpm_version(s);
>   }
>   
> -static void tpm_tis_isa_reset(DeviceState *dev)
> +static void tpm_tis_isa_reset_hold(Object *obj, ResetType type)
>   {
> -    TPMStateISA *isadev = TPM_TIS_ISA(dev);
> +    TPMStateISA *isadev = TPM_TIS_ISA(obj);
>       TPMState *s = &isadev->state;
>   
> -    return tpm_tis_reset(s, true);
> +    tpm_tis_reset(s, true);
>   }
>   
>   static const Property tpm_tis_isa_properties[] = {
> @@ -168,13 +168,14 @@ static void tpm_tis_isa_class_init(ObjectClass *klass, const void *data)
>       DeviceClass *dc = DEVICE_CLASS(klass);
>       TPMIfClass *tc = TPM_IF_CLASS(klass);
>       AcpiDevAmlIfClass *adevc = ACPI_DEV_AML_IF_CLASS(klass);
> +    ResettableClass *rc = RESETTABLE_CLASS(klass);
>   
>       device_class_set_props(dc, tpm_tis_isa_properties);
>       dc->vmsd  = &vmstate_tpm_tis_isa;
>       tc->model = TPM_MODEL_TPM_TIS;
>       tc->ppi_enabled = true;
>       dc->realize = tpm_tis_isa_realizefn;
> -    device_class_set_legacy_reset(dc, tpm_tis_isa_reset);
> +    rc->phases.hold = tpm_tis_isa_reset_hold;
>       tc->request_completed = tpm_tis_isa_request_completed;
>       tc->get_version = tpm_tis_isa_get_tpm_version;
>       set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> 


