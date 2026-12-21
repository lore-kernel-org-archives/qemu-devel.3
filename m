Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC830606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UPDjb6af
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfXS3-0006Ep-RE; Mon, 21 Dec 2026 02:04:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xfXRr-0006Dv-Rp; Mon, 21 Dec 2026 02:04:44 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <borntraeger@linux.ibm.com>)
 id 1xfXRo-00054G-VL; Mon, 21 Dec 2026 02:04:42 -0500
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL50Fa4653832; Mon, 21 Dec 2026 07:04:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=WHBxHw
 Oq4EYZAflZVB4nOXjB7NKgcE9yG+oTqTmkMno=; b=UPDjb6afiGRxOiiznzvP9d
 ZwPiiyTtPd96FM3JYYXQkldKsx96puVelt2qQjqEoOFdmvjdUX9WiuTZDYLIpeZP
 BQtQSld6j/+nPRPxm8tn+yURxFjOacsAayGjd4lQqkgffgeo+SLjSKlblrUw8rsa
 ucu8oaZP2jsJljhqZyXYbzNzJmB8pVJXtBhO4iON9nyXh7Re7Pqf7lBjvnfK4a7i
 RvKKUw3et8wgHrSwSwWXDL9pM0Rl5zPQnWBSIDQylGz78Fd162kYXlXIIiyjpQb2
 B3pO962N7SgH+6x/3+KwI6oQ1kW4jjMxSXjPk9wDDgj2Gn5/UjoHxb4svqalN8+Q
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4yfv1-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 07:04:39 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL4acWp1774504; Mon, 21 Dec 2026 07:04:38 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffum35-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 07:04:38 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com
 [10.39.53.230])
 by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BL74bIO12845716
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 07:04:38 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 8BDB858066;
 Mon, 21 Dec 2026 07:04:37 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id AE15358054;
 Mon, 21 Dec 2026 07:04:36 +0000 (GMT)
Received: from [9.111.40.169] (unknown [9.111.40.169])
 by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 07:04:36 +0000 (GMT)
Message-ID: <5112439c-f1f6-4d57-a00e-50ea1cf7f854@linux.ibm.com>
Date: Mon, 21 Dec 2026 08:04:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 24/27] hw: mark interfaces secure if used from secure
 s390x machines
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org, qemu-s390x <qemu-s390x@nongnu.org>
References: <20261218111704.1516266-1-berrange@redhat.com>
 <20261218111704.1516266-25-berrange@redhat.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261218111704.1516266-25-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfX4+w/DwtfIWGC
 IyTjjZ7OE3mAbrGMqY06wcNPw458uXaHdcCTPp+SPtkqcICQLNI3DjsSfnrOGTEZmUrQF2viEIy
 yBOu91tE1opaIc+7vRYF4oQqBdnQKOU=
X-Proofpoint-GUID: 8O6XXvsSQv6fwE62OYZKqyFmxRvoaayo
X-Proofpoint-ORIG-GUID: 8O6XXvsSQv6fwE62OYZKqyFmxRvoaayo
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b28cf87 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=20KFwNOVAAAA:8
 a=ZRCic50bW4zRc4GoPYMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOSBTYWx0ZWRfXzst35cJ2eJY/
 D9iyAtNlQgd7Wy6QEb9YeIps8sb869ruPSZrpeIyTXF9WVZPdIewfAL7ddjIXeIGlmZCTrufiGg
 FA4ql18WtlX1pG/X42arY84LAOGLAZS/EErfosyFZMhg5Y3Z9piZ5LAYrlA/TeCKscR7jCwQMcs
 EmgLpzh8Uv1M/gQzi27ExQodMy9x6l8xsJqMIxIOuVdYS1ORUTqkuIGrl16qJcqwFL2U3OdqWGR
 FRwk5kDV0rbWGmCHZ8Qkj9uVc5p/I0Yod17qB3k8gn2b5BA5kNZ2dvdHfz5dQkVTBLnUNCiyhCs
 AH2PFoXX35jIgT3KHDP1cxmBdtQ6+aZk5OdjL17GvqDXlTpudK0qh0zlV+s6DDAx7Nckcl7+09g
 5QiK0Gfd4CdoUdGP5KiwWEJF0rsgYueqaN1HX+MUTtoLVdn0ZHZsSuFufGOtu08rpw3p5/C6QnP
 9XXHW0TC5ogw2h7I5XA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210019
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=borntraeger@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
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


Am 18.12.26 um 12:17 schrieb Daniel P. Berrangé:
> If a device is declared as secure and it implements an interface
> that interface type should be considered secure too.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>   hw/s390x/s390-skeys.c | 1 +
>   hw/s390x/tod-kvm.c    | 1 +
>   hw/s390x/tod.c        | 1 +
>   3 files changed, 3 insertions(+)

please cc qemu-s390x.

[..]

> diff --git a/hw/s390x/tod-kvm.c b/hw/s390x/tod-kvm.c
> index c9b8896b638..93d3188e4ed 100644
> --- a/hw/s390x/tod-kvm.c
> +++ b/hw/s390x/tod-kvm.c
> @@ -163,6 +163,7 @@ static const TypeInfo kvm_s390_tod_info = {
>       .instance_init = kvm_s390_tod_init,
>       .class_init = kvm_s390_tod_class_init,
>       .class_size = sizeof(S390TODClass),
> +    .secure = true,
>   };
>   
>   static void register_types(void)
> diff --git a/hw/s390x/tod.c b/hw/s390x/tod.c
> index 81bce90c030..f72373fc303 100644
> --- a/hw/s390x/tod.c
> +++ b/hw/s390x/tod.c
> @@ -135,6 +135,7 @@ static const TypeInfo s390_tod_info = {
>       .class_init = s390_tod_class_init,
>       .class_size = sizeof(S390TODClass),
>       .abstract = true,
> +    .secure = true,
>   };
>   
>   static void register_types(void)

these 2 are devices and should rather go into patch11.

