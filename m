Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00676606A339
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=bDtN+bnw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZA6E-0002Rg-3z; Thu, 03 Dec 2026 11:56:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xZA5f-00025Y-AS
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 11:55:37 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xZA5c-0005Ro-2X
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 11:55:25 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3G4Ztx2208828
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 16:55:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=L73w+h
 Tg8uGR3a3OII1J6q4GaDXd2AxUu8ABLJFItmM=; b=bDtN+bnwnUJVlfZcf8ggEs
 Z5+p+cZ+rOwKvP6VFiSdGfr5yDEP+2Gg6iU+0xnfvrP/8PeSoKD0ICAnI5m2F0gI
 MzJvBSCINCwhuREOISN4P2CWosurR/gKM3QY/fLg6YSOtcgLuT2D1sacW9gPm4fw
 pK/kaMJ4ueeXTx6Qdh8DGpsfc+zLoVekQCPToV43k1pAIgg2oZbqGp4TzA7xAAMp
 dwchfmjtBMiKd2DkK2S3d9jyBSNxZC+Xwf5kkAuqulMIf2Uxw3a6kxRrG82EPd26
 j+LNYzJTgjPITAhJ5hLtSSWMcaURvHH614MfUC1G9364XUoq2MmOAOVlVCnim3jg
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pmtg1mj-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 16:55:22 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3Fp1Vj3799758; Thu, 3 Dec 2026 16:55:21 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq9aa2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 16:55:21 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B3GtL3Y29032988
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 3 Dec 2026 16:55:21 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E19DF58069;
 Thu,  3 Dec 2026 16:55:20 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AAA4258052;
 Thu,  3 Dec 2026 16:55:20 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  3 Dec 2026 16:55:20 +0000 (GMT)
Message-ID: <68acad9a-ce6d-4a55-b94d-0eb2a9864814@linux.ibm.com>
Date: Thu, 3 Dec 2026 11:55:20 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] hw/tpm/tpm_tis_sysbus: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
 <20261130-b4-tpm-resettable-v1-3-8222931a1f92@gmail.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-3-8222931a1f92@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: njBa_cnRi0H2fWm5wMooM_Fu6is7JMLT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX9lyl+a4WGVFp
 yljrDbcYrQUwGFjMH7CLra0SEnoxEJFJtvqu+FbH0/5Lu3ZqJ2Hms7gdiGHUkPirlRS3V9RQlP/
 ZNRlB5Cl5JzXt6RPs4J8hDxb/a5SWgrKtA/2hB+FkJP8LKTc1rSCrq0TGrDjd9q8d7tqpxGRMzC
 W/GeUlW4Nmer+eoAxJ1hUtr/7lr7NnmvCdfhtTkVOFAT1qkO9krSvCaSrwNc4xCc0FuKuPYXmSj
 QGnK/EvjoLWaiYutOOk+davfiioDS+lWxJQaI3kRRW0T+T7Urt8tpP3qgBbvqhS2PbWrrRTQ1y7
 szWKA5j/wC2DGxrVwURas+HfsUSHn0bpnbezymzSWwEHT9L0Im+UuSsiYnAR/foUcvd1GpjOSsh
 DkIivnBkVD2WadMahzNlMm+VNlO0NBxxXuaOOXClsSqsFP+28X/b3Jlc0D3c582QWk3B/DKNk2d
 cNDwgoW36QXWyBHDy2w==
X-Proofpoint-GUID: UYtHJSBgnFgf47uBPYWzA5VtHKjEwDhi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX++FR1uOzRXWm
 57OiruADAOwqaFH79+lE8aRcB3SpLsK0HEhb91rg5GVz1IS6JqWAW5qe4YKjMI/bAry3EttBr5/
 OJX87AG06nKm2iLGyJiC9aTdxtVoCTc=
X-Authority-Analysis: v=2.4 cv=U9cHnuru c=1 sm=1 tr=0 ts=6b119efa cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=ecurS3UsFflgHsZ8PKwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 phishscore=0 malwarescore=0 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030066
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
> tpm_tis_sysbus_reset_hold().
> 
> Also drop the void return statement on tpm_tis_reset().
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>

> ---
>   hw/tpm/tpm_tis_sysbus.c | 9 +++++----
>   1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/hw/tpm/tpm_tis_sysbus.c b/hw/tpm/tpm_tis_sysbus.c
> index 0afb52c..1962498 100644
> --- a/hw/tpm/tpm_tis_sysbus.c
> +++ b/hw/tpm/tpm_tis_sysbus.c
> @@ -83,12 +83,12 @@ static enum TPMVersion tpm_tis_sysbus_get_tpm_version(TPMIf *ti)
>       return tpm_tis_get_tpm_version(s);
>   }
>   
> -static void tpm_tis_sysbus_reset(DeviceState *dev)
> +static void tpm_tis_sysbus_reset_hold(Object *obj, ResetType type)
>   {
> -    TPMStateSysBus *sbdev = TPM_TIS_SYSBUS(dev);
> +    TPMStateSysBus *sbdev = TPM_TIS_SYSBUS(obj);
>       TPMState *s = &sbdev->state;
>   
> -    return tpm_tis_reset(s, false);
> +    tpm_tis_reset(s, false);
>   }
>   
>   static const Property tpm_tis_sysbus_properties[] = {
> @@ -140,13 +140,14 @@ static void tpm_tis_sysbus_class_init(ObjectClass *klass, const void *data)
>   {
>       DeviceClass *dc = DEVICE_CLASS(klass);
>       TPMIfClass *tc = TPM_IF_CLASS(klass);
> +    ResettableClass *rc = RESETTABLE_CLASS(klass);
>   
>       device_class_set_props(dc, tpm_tis_sysbus_properties);
>       dc->vmsd  = &vmstate_tpm_tis_sysbus;
>       tc->model = TPM_MODEL_TPM_TIS;
>       tc->ppi_enabled = true;
>       dc->realize = tpm_tis_sysbus_realizefn;
> -    device_class_set_legacy_reset(dc, tpm_tis_sysbus_reset);
> +    rc->phases.hold = tpm_tis_sysbus_reset_hold;
>       tc->request_completed = tpm_tis_sysbus_request_completed;
>       tc->get_version = tpm_tis_sysbus_get_tpm_version;
>       set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> 


