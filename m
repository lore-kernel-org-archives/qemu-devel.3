Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10844606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bxd3m+i3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PgiMaz1G
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdamr-0003VW-QG; Tue, 15 Dec 2026 17:14:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdaml-0003Sh-Fj
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:14:15 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdami-00037O-7I
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:14:15 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLH51d1009879
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:14:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 z6B4PgnYuBFGXalEI/buHT7EBbKrktfXuADTlZrxZR8=; b=Bxd3m+i3TXJAg6mi
 cy6Qtc8g44qxCXOf0+3tyCnDlaVu5kW2MohXAhU5tMv+p+pKcELtu5O4pUkq5g1a
 CftOJ9xhAyzidLA15tUVY3mcwYIg2JOo0kNqdeAvjB8OJ4z8FJcGEvkKY6NR8DJl
 qcXsmgqDK+OVHbZQ6GwPrQ2y3LqBiScpgPaOe7YP7sRncaBePUc8oZbZifhKerp4
 BCw+5VurblFtxjG2O1AzMJvhDavBtmbXcCXeaclKj6xvt3VST2SidDs5LpIEMOee
 IRK9VQAaJ6AVHGuEGQMzrK6R8zfdNja1L4ag18CXu2dOF8pQgFMh8uamId4j55xF
 4NtzYw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8smdn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:14:10 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b421417c3cso1454181a91.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797372849; x=1797977649; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=z6B4PgnYuBFGXalEI/buHT7EBbKrktfXuADTlZrxZR8=;
 b=PgiMaz1GAl/MnUy3Q6qzuVKs52Z3fRrAIhJzRT5DjK91mf75O9RUVQQXTjNKmjIHfk
 AFMPOpCPjkj406iBpnDxJBzOTyCvDThb8EuwWaLfJb/EC2IXwEh+OCRid766SY58eH4x
 jmq76pkI2xB1xC/aCpSfv0zNJ3WuSa16Pi0DUu2q6YsnliVk9BugXigwrYTZRLBfTtFq
 50euZHrMhcsAFSpixLiCAzUEx/mI1KSnPuwBwvlMQyCF0kNiY8U+7NMWLwy9wg83X2ff
 O8oo+lB9R+YQEZUiAzzzqv8lWbg9FZi+xzo1eBmKxqbGvE+n5kQbF7rRRZ4WMeHX5ck2
 j6zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372849; x=1797977649;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=z6B4PgnYuBFGXalEI/buHT7EBbKrktfXuADTlZrxZR8=;
 b=bKWyaHmeF9l1OuyDYVIsNcDEmQQGLiJoUBLq36wf1ylZv6P7JicrNySDK37r+WneST
 AyxpGVNlauNrjbf7wmfh5zJx8UEuTJb7KQwhFKqfJNrsNRrV7pqxSFpLnT0whsUmHT6k
 mSgKn1h7JO1Cy4Sp7vjz3YSj0ssaAMN3ByNyV4MkIhUsnOx/56AaiuAQu97xEe5sK0dC
 Il3qCKsglUEYbvLBf0hUT2l5lOSdddgmwXhyg7WysfgUMLUhuecDTdYXAoFVEpsP0aOv
 vS+kJj85D3kfYfxDG4YqoF42+2oZomiW6JpI/QL33imbHqT+2mc0UxGS8wdHQe1rDJ5T
 S48g==
X-Forwarded-Encrypted: i=1;
 AL+hErGlXTS6yShZammcHT2rNbgnL8Rv/b668rVkdJD28FHfbM21khu47FZ7SIra6nCJAwYCGFrvCmIb6+Cn@nongnu.org
X-Gm-Message-State: AB4q+uH8mAqlG8OBK1JcE2FnDciXmn3JM0PRneGsm/espfz+Md/ioKim
 RbWQJ/xfQW1CN9JtWJv+V45XWg0b9Js1pvX4NP1dR+fwqYknuK7dL5CQLlGXg6Lv+G3Y2eqSawG
 FBAZTzI6ElBnMCf9axOX4AIXlY/HrnY+/4ZdMXc5KNDEZbz13q1wN9yaAog==
X-Gm-Gg: AZFdTZeUTY955jVZ1N1aHd1ep5Ar+38qsaZPhBgDkzbCXQwXtgYI13GMM/nVsIA2VYx
 5jYr6jNY/MJK1rkm4f4OAOlCyOeOXFr0vxMRs9kHXlZbojmesOaKhBZyEsh/yLB21Ld3x7YLuWD
 idGSn2k8WIce7ZgNaTu3x3h/VsAhDmVyqSHBVGVgqQcWlTuKxd2XTD3vs6bzk55mVXJtMdqICs/
 RsrsQB0uLWKxvZyGOO34qe8v5WcqBB9xJI+7MvK4SAVkD1kCANmpN6wnJ7zA99/M0Bc9igEp59R
 oiGhctYddhUSUxEednJGO2soHNCl8MSTut8D/IPLAwO7rMTZM59AOLOYAwFd+fF4A5yeY9NEeaW
 MCsvFo9iODte4Rfxs6TD3UVWjotxdnkcM4uzyJ6jrrfQFjOrx55KkoqUTzsrhKS7E3KxeykLqHk
 9ad5uW1OoYLf6V1g1pMsyj3trDQdZtUsfpxfW7HTIUJO0=
X-Received: by 2002:a17:90a:c88e:b0:3b3:b36e:8c40 with SMTP id
 98e67ed59e1d1-3b94c9fba4bmr19498a91.62.1797372849023; 
 Tue, 15 Dec 2026 14:14:09 -0800 (PST)
X-Received: by 2002:a17:90a:c88e:b0:3b3:b36e:8c40 with SMTP id
 98e67ed59e1d1-3b94c9fba4bmr19487a91.62.1797372848492; 
 Tue, 15 Dec 2026 14:14:08 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b945e318c3sm616747a91.1.2026.12.15.14.14.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:14:08 -0800 (PST)
Message-ID: <8d524792-2131-41c2-9a47-30f95cfba0cb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:14:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 02/10] target/hexagon: add PMU system and
 guest registers
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
 <20261212160952.1363423-3-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212160952.1363423-3-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b21bbb2 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=sUMRJTXdTA1CLx7lk-UA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: I4_UD7J1asSDQAt2bFf370cS02QX_QqC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4OCBTYWx0ZWRfX8U98OmI8ROfO
 Rxlb/8UvnxWu90YdR5mBoX+Yp9J4AnWXPzuBZU01L78mKBt31y5aCfkn7//m9EYIA465TGApIUD
 UmmfXt2sZW0q8RmCV+V3ksPLnpMjxoo=
X-Proofpoint-ORIG-GUID: I4_UD7J1asSDQAt2bFf370cS02QX_QqC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4OCBTYWx0ZWRfX5cucx5ixi4d+
 7QZgZsqSQvkrKI3PaMn6RjZHn/txYCkFnyWH0vUe/lR3VRm40ak/VK1BUZ/5b95I8fB7pA/cqtP
 E8V6NNW09tKNQ3tWtsdUgWiaZOawo30EiJtSo9fvIkzOs7SRRBTztOK7huTwUQx8tZXQ5qaw3mQ
 BB3EHjdyFgg2b/1/aps5AGf+qBaRX6Iwqg2tA6g+YIgEV/DKozc1hYv4oJY6v6WJH0Way10IAsg
 kxTahmhPeXkxC2A+kwF5Sw0K4CAIIFxOJ9jmjo6p7kJt3aGGG3KjCHHHta/uzp2nVP6qp7k7o6J
 4RUJAHX0KlfyqfnQSwKE9Dl4y8Jz0v+L6Ur4wHaTkhW1+SWd/1tNAU5qxdLaj2tMue36xpLfvFi
 Jf65neI945QcGeJuMO70kcJ1kqS5LeHQLX2PvrCq+Av5cz6p2FjIUkRd7BxhA/JytQyW9zT7xGb
 KPFyDJMMqDMSx+ZlgtA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150088
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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

On 12/12/2026 8:09 AM, Brian Cain wrote:
> Define the PMU registers that the architecture has beyond the ones
> already present.  Grow NUM_SREGS to cover them and give them names,
> including in the gdbstub register description.
> 
> Keep the migration streams of the CPU and of the global registers
> unchanged by migrating the registers that were already there as before.
> The per-thread system register array only uses entries below
> HEX_SREG_GLB_START, and the registers added past the old end are either
> reserved or handled by the PMU device, so there is nothing more to
> migrate for them.
> 
> The new guest registers use the last bit of the implemented-register
> bitmap, so make it unsigned to avoid shifting into the sign bit.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/cpu.h            |  2 +-
>  target/hexagon/hex_regs.h       | 12 ++++-
>  hw/hexagon/hexagon_globalreg.c  |  9 +++-
>  target/hexagon/cpu.c            |  7 ++-
>  target/hexagon/machine.c        | 11 ++++-
>  gdbstub/gdb-xml/hexagon-sys.xml | 79 ++++++++++++++++++++-------------
>  6 files changed, 81 insertions(+), 39 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

