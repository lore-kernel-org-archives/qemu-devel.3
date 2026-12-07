Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA47606A330
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DdCjTAB0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaeFG-0003lt-VR; Mon, 07 Dec 2026 14:19:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjrosato@linux.ibm.com>)
 id 1xaeEy-0003Xk-K1; Mon, 07 Dec 2026 14:19:12 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjrosato@linux.ibm.com>)
 id 1xaeEv-0002MO-2P; Mon, 07 Dec 2026 14:19:11 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7GUbW81012915; Mon, 7 Dec 2026 19:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=Q5i9Kz
 Pjan7CQbeEW/NWPXTt9Av5DwNsZopdtZffoYs=; b=DdCjTAB00iRoawcmZ+REp3
 CDJ2RnjBgo+i/aJ3miVE+PxyUMqHA0uCsGyOat/udZYHdyo2qINhM2Qpai1mm7xP
 rzye3BFS5HDe8A1sGFzTdBnkCxwLdRcwOaa7ru51ZT26hEz6TgFy3hy4D1XzG5sc
 gULMI6UbZx7usr/LWcmkGMsOiEUXlJfyLbnk5h1v6qySWLvH26tuIrYda9477Owg
 qmX37wKILYZ1bJGYuMzU2sMcolfd6aHaiWHLLqAJ1LInqVxf6/ywaOj0LnoSfe+m
 XD6gFncNVJ9C8JLOuLpCN9xk5AT7TwVdluuQoyPvFZj9fI5D23wN1wBRKJA0vg/A
 ==
Received: from ppma22.wdc07v.mail.ibm.com
 (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qjek6-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 19:19:03 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7JAEYh2048621; Mon, 7 Dec 2026 19:19:03 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
 by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavq0wh-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 19:19:03 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com
 [10.241.53.102])
 by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B7JI8wU26018386
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 7 Dec 2026 19:18:09 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9814558063;
 Mon,  7 Dec 2026 19:19:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 19A425803F;
 Mon,  7 Dec 2026 19:19:01 +0000 (GMT)
Received: from [9.61.170.241] (unknown [9.61.170.241])
 by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  7 Dec 2026 19:19:00 +0000 (GMT)
Message-ID: <11a62e89-b4a0-4fa3-a635-cdcdf39edb46@linux.ibm.com>
Date: Mon, 7 Dec 2026 14:19:00 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] pc-bios/s390-ccw: Print message if maximum boot
 attempts reached but devices remain
To: jrossi@linux.ibm.com, qemu-devel@nongnu.org, qemu-s390x@nongnu.org,
 cohuck@redhat.com
Cc: farman@linux.ibm.com, zycai@linux.ibm.com, jdaley@linux.ibm.com
References: <20261207141840.3112671-1-jrossi@linux.ibm.com>
Content-Language: en-US
From: Matthew Rosato <mjrosato@linux.ibm.com>
In-Reply-To: <20261207141840.3112671-1-jrossi@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: RVtpF-oo58MroEt4NPy3CtJHYjV3DK8e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX/vZqbNXAvLSg
 0I22wPeoYdch5TsqhB+lBsW2AI44QWRkOQcbofHfTjHm5VUvEHHzEfNZpXbEE3n2aDHu+fhbyvF
 laj18LvEFsGiqm7Vib7hq6tTPVk3Dg2/lYKerb85ip61m5IX9wPQoNQWyYHBA/BC3A6vVqloj9z
 s5ylS2bCdo4vuSg7Ev7bqUtUUw7lMlT7+jMLfBFka36mSpyqm99MUf/j7AlzHdZGglnVmfJsdKC
 gXoqy5lnWgCwWcUKugUsFPUKX6NDEzRD679HcOj9K43SWRlwb27vsD3NWJbuxnACwO+CwFUHxLM
 x4GgUU1k++s2NN3jLr/XF0Z0me29208NccP906UosqzaFptTFLDXxE4nMW5lSxW0bWBxRU186GS
 52ZdP1g//dUiay7R3xDHCF4J8d3TxIHHlv7Be3fAvUOTZGvJZ+eByHH9QC6+EUuYOSYMmXoJ/66
 5LYS6nyf3+m+dznxLyA==
X-Proofpoint-ORIG-GUID: RVtpF-oo58MroEt4NPy3CtJHYjV3DK8e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfXxQ3PAIm1rOKi
 fnqjjdk/Z5MG6vYI9XXS3LLRLQIWWxg8Cq9bQkhl5RXKhcOJz5nKGiSfy6W8nwaP5Ryi6CrW2Q0
 a9FrVPF/e+5ulmgiIp6L4kITCugLpaI=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b1706a8 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=wMYNgp15d2YzHhubvroA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070065
Received-SPF: pass client-ip=148.163.156.1;
 envelope-from=mjrosato@linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> --- a/pc-bios/s390-ccw/main.c
> +++ b/pc-bios/s390-ccw/main.c
> @@ -439,6 +439,11 @@ void main(void)
>          have_iplb = load_next_iplb();
>      }
>  
> +    if (qipl.qipl_flags & QIPL_FLAG_WARN_TRUNC) {
> +        printf("\nMaximum %d boot attempts failed, aborting without trying "
> +               "remaining devices\n", MAX_BOOT_DEVS);
> +    }
> +

I wonder if this should be its own panic message instead of printing
both this + the panic below?

>      panic("No suitable device for IPL. Halting...");
>  
>  }


