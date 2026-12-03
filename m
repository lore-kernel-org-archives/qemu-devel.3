Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458B7606A32D
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 16:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=au5sPjMb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZA4c-0001sE-D5; Thu, 03 Dec 2026 11:54:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xZA4b-0001s4-35
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 11:54:21 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xZA4Z-00071x-70
 for qemu-devel@nongnu.org; Thu, 03 Dec 2026 11:54:20 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3G4i6H2575102
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 16:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=xkxLqW
 ynxsf47hTVl8hgPtcW6WjQkz7a2TjELgFLQMU=; b=au5sPjMb5dYI7RieJxdmdm
 Uo7cc96OEu/cJC3avJf9541ox+uHDTfm4x1PHtWjl2NHsudib0///4RNlUdF20W7
 KXW7NKp9cvhfN+wUOXFMdpekKzniibqn7Iv7JJVD2uPnYwjCYC3JO/IIxROQOwNJ
 /zoJ8x2jkRmraKpD24fDyNYUscSse1kAFfRv04jsj4rzWXfKvvyP8TOhgHtHyxjx
 NcFSuXW5XPzCjgacE9/S825Q3B5nDt3V4h+F+9lzYjXog6W9Qj2Qbu5HeThTEobs
 IwV0UdyIytgdvnA3rbrxb/M5gghfWUEa3YQcjuUoJ6HlKQTCBBMhnw7Xl8I5AVeg
 ==
Received: from ppma12.dal12v.mail.ibm.com
 (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7ncj028m-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 16:54:12 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
 by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3FpD1n654980; Thu, 3 Dec 2026 16:54:11 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
 by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1hmxn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 16:54:11 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B3GsAJq46727556
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 3 Dec 2026 16:54:11 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id CFD4758055;
 Thu,  3 Dec 2026 16:54:09 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 14E2758066;
 Thu,  3 Dec 2026 16:54:09 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Thu,  3 Dec 2026 16:54:08 +0000 (GMT)
Message-ID: <5891bd22-c50c-4365-91f0-450e1ffd7747@linux.ibm.com>
Date: Thu, 3 Dec 2026 11:54:08 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] hw/tpm/tpm_tis_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Stefan Berger <stefanb@linux.vnet.ibm.com>
References: <20261130-b4-tpm-resettable-v1-0-8222931a1f92@gmail.com>
 <20261130-b4-tpm-resettable-v1-1-8222931a1f92@gmail.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20261130-b4-tpm-resettable-v1-1-8222931a1f92@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX7AbtxK6LLfQd
 j0XfOm7b/DYO01oG3wvHs0MxQjnN46eUKz/SMsrZnXOv2MaL1csRc0d+M+9lqH9TJWg45cSTl4b
 RhZMmflpHR2uH8H1Nfq5XnoCcjkmUNQVvuezNpLDlaXDXZAUSl7UyNnaXhHSjRUOY74C49U6V7P
 lOZMqjfVhgxK5EzhpKElvmXLDm61kOlUDbXe3me59Xu+pd8LUB8voHHYvgJ9e6tSR+HdWY3WCrv
 w3dT9sP6zbn2gRv5If6Bw8P5NaZ55Z8UU6xqCgzH16gKfCI9kfZoIfNiP5w1do5V2Um8k/k2gZ0
 W23wCeTo8gfBCCEGiNqxsgtfEPxX2leRPJ8l8JoOe41OsZsIGknOkhTYawOzdRYK8T1KCMwqk9Y
 G4sjEAy8iptrcKHgMc1wWwC1yyG7B9gfn4Ognz8MU0ipdcr+XPKILj0HEQwPUV37u/3VD0voifY
 +kFwtNLSMQ4T4BYww9Q==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b119eb4 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=pGLkceISAAAA:8
 a=VnNF1IyMAAAA:8 a=07uknc2hGZubNDzbuvkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: w1k-cKpXTRq6EaRkIhjGYvktFoptXM4H
X-Proofpoint-GUID: mGohs9HvaL6yvL20QEctN-NsX_Wnv2xf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX8wfAD5K7Y6N6
 4jbYNSqwoUZUiXvAvBBzdJcRt4P+DQNZAi6l7K7c3Gio9Ci8KpGdnSKU4lkUp+zdP0W/T2m/jrN
 KCqz6FGuWaTI+JFe1NA7KkDfs42R+lw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030066
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 5:59 AM, Oscar Alejandro Sánchez Lucero wrote:
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> tpm_tis_i2c_reset_hold().
> 
> Also drop the void return statement on tpm_tis_reset().
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>
> ---
>   hw/tpm/tpm_tis_i2c.c | 9 +++++----
>   1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/hw/tpm/tpm_tis_i2c.c b/hw/tpm/tpm_tis_i2c.c
> index 302296a..82a956b 100644
> --- a/hw/tpm/tpm_tis_i2c.c
> +++ b/hw/tpm/tpm_tis_i2c.c
> @@ -513,9 +513,9 @@ static void tpm_tis_i2c_realizefn(DeviceState *dev, Error **errp)
>       }
>   }
>   
> -static void tpm_tis_i2c_reset(DeviceState *dev)
> +static void tpm_tis_i2c_reset_hold(Object *obj, ResetType type)
>   {
> -    TPMStateI2C *i2cst = TPM_TIS_I2C(dev);
> +    TPMStateI2C *i2cst = TPM_TIS_I2C(obj);
>       TPMState *s = &i2cst->state;
>   
>       tpm_tis_i2c_clear_data(i2cst);
> @@ -523,7 +523,7 @@ static void tpm_tis_i2c_reset(DeviceState *dev)
>       i2cst->csum_enable = 0;
>       i2cst->loc_sel = 0x00;
>   
> -    return tpm_tis_reset(s, false);
> +    tpm_tis_reset(s, false);
>   }
>   
>   static void tpm_tis_i2c_class_init(ObjectClass *klass, const void *data)
> @@ -531,9 +531,10 @@ static void tpm_tis_i2c_class_init(ObjectClass *klass, const void *data)
>       DeviceClass *dc = DEVICE_CLASS(klass);
>       I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
>       TPMIfClass *tc = TPM_IF_CLASS(klass);
> +    ResettableClass *rc = RESETTABLE_CLASS(klass);
>   
>       dc->realize = tpm_tis_i2c_realizefn;
> -    device_class_set_legacy_reset(dc, tpm_tis_i2c_reset);
> +    rc->phases.hold = tpm_tis_i2c_reset_hold;
>       dc->vmsd = &vmstate_tpm_tis_i2c;
>       device_class_set_props(dc, tpm_tis_i2c_properties);
>       set_bit(DEVICE_CATEGORY_MISC, dc->categories);
> 


