Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0FC606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPLe3SEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JD3Blget
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyLW-000873-Eu; Wed, 16 Dec 2026 18:23:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyLP-00081I-IF
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:23:37 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyLJ-00089M-VR
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:23:34 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6ZG51242315
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:23:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 93QirAv1naFQ0YYzZ8XaqtdTBofgLMuEJEd6CcIoPek=; b=oPLe3SEaET5PfBWO
 jC+Gh/PacG78D5N9Q4F+auLUjMS2xj6UpAWWAPyQk813aYdDtrvDbe/Wjef0rrNK
 6o5+3T9EDi+ZvOReCEzFk7G/dvpBWkdAYmyitKP2PBiwL4R3WwHE85kxvdYCZ0Hj
 jBFNvNw6xNuoEA2olSTTZ/JvlZ5bY5usXAY8YDv8ey0ylKnrCx4DMebfjUuYHiX8
 Qn3yNUoc3gVjiz1nyFS1DdYkzOTbIG3ihZeKhE684k9GxCSq3K3WEqE54QuzSDX9
 3nnGovZvXy0jJxoVr/LgD/1BI7K111Xsm7H7ua2/0UFgNO2wPs9YGCkaXMlkbj43
 iYUGXA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstyvj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:23:28 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3869accaac2so42993eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463408; x=1798068208; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=93QirAv1naFQ0YYzZ8XaqtdTBofgLMuEJEd6CcIoPek=;
 b=JD3BlgetBjxqGRnQinUTek7dduXNxBmZQMljCyuTWlFwRZQRW0QlgXeg1AF3h1yBt7
 yN2snqtZFwSBFLTbVR2qATIg47h+/D1hF877O1fhHK+8DbGqBx0i6ebV5a+DR4f0SS+L
 6mtDnYUDw7F2ob9M6BUVt0xn/cqgSX94SJhummkVnF3DW/ktp4d52D0fUKWd3iESl0V+
 vNdH9EwPbmO/olL7+lC48ei/AJCK/jqOidKFSHsfXzwpOqOut5cmfq3y9aO76eMjW+JJ
 DgNFdiNnL3yx+8meAZWqOMwB61UxVf6Ve3fpU1CcHRmW3twbgZAOSr4V7J6sIuuwbqxu
 9JiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463408; x=1798068208;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=93QirAv1naFQ0YYzZ8XaqtdTBofgLMuEJEd6CcIoPek=;
 b=J0C3ABSleitTRwMGp2agFVyIOcXuIBLq3oCAxGG2kKKjB2rkhAYxbp3Y0T5fOm3g4/
 MZJ/u9afaJSYURxT/9ZCOpCLpCZVuwi2fDik/liMzxjNfmEgxBLdWXgLcNYR43t2WDOs
 7DQs0shbaMLgaQku7U1+8DN2h8pgayuWxbR0cv1ltH+QDYv9O7FRhf0Bv9v5TGpXxq3x
 FeKbMlaIPrQQ6G+JX8hiMKRQ2n2V13JBPJtmwKpAVlEc0N7caOSsnO1LY+Fin5mFvqN7
 /aW/WEEwLeCB7dHLDbQWQdDQSExm+LBgUE2bXnn0JK88wgGgbf5MGuaxfFfUCiuCxtUP
 3gPw==
X-Forwarded-Encrypted: i=1;
 AL+hErF0YqeAWEcdxI0icKd+70nTCCdNiItJWc/K6djf2uTDPAHVAhq0xp+XXOgfAmEoH2q3Q4Cpf+tVUyyA@nongnu.org
X-Gm-Message-State: AB4q+uGN3p4N6BquI5SWl5F0HKxjdO6aG5QYHk9hsK8svImrNJ9sUqnx
 qtoy6/AUHQ0/DvW2gAJMfEFOj51oNrqnT1jC6cnw209+VA7QBHVuWCzmVan+mobuO7VtZAUmrrB
 kGmhVoMJYd9d6g++XoEPZBmkwluMRFZCUN6oLJWEtHnpFmFDStpaO0WbRdQ==
X-Gm-Gg: AZFdTZd7dZD2YdIwe9Gsz4t7Nvwfxlimi86Q2BAczce1poxLsgFYQIBocuazUhd8ATi
 j1QvjyDgOtP5oU9njdB1oNelwnPC78n2GHK4RjzI1wYoHPu1nsNzQ1DT5dhVbL3QsMSULujXpFw
 zCsVYtddO8wTStbtXVg/0NWy4Fb8+ykCNd756rHf5veF2oPvp33EX6SpvUigPH2AyVzROowkcgb
 RV7xJTJogFVO0FSXx16Xmq0kF1qIpZPQuzInWz5Yw0Nqb51Jf0yscdq8u3uwdrd6vrt6dwh2n9b
 JbjS9j9+Dfxij/X8e+COxl0OmxbSZqCea7OWJCIHYYqZRgtqxjHTnPwco5pMQyxzO1PGwiY8oj8
 tkV/fhSYmQxUyYrQ53VpQpx4Uiy1GBvrNR3n7GDxUjxo4WDQpuhWBxR331X960hJK9FS16rGHPy
 UC2aWWPStkCMkKP/jQVAOKlmbtzVN+Dof59xr+b2CP1O6NoS5dYkERJg==
X-Received: by 2002:a05:7300:f3c8:b0:387:3d8a:d7f6 with SMTP id
 5a478bee46e88-38a655ae51cmr1412416eec.0.1797463407278; 
 Wed, 16 Dec 2026 15:23:27 -0800 (PST)
X-Received: by 2002:a05:7300:f3c8:b0:387:3d8a:d7f6 with SMTP id
 5a478bee46e88-38a655ae51cmr1412382eec.0.1797463406589; 
 Wed, 16 Dec 2026 15:23:26 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419cb30dsm14955570eec.5.2026.12.16.15.23.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:23:26 -0800 (PST)
Message-ID: <230eb1e3-6730-4fe3-924c-c22dcbf86ea5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:23:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 03/20] target/ppc/cpu: pick PPC_ELF_MACHINE at run time
To: Utkarsh Verma <uverma@linux.ibm.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: Chinmay Rath <rathc@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, Nicholas Piggin
 <npiggin@gmail.com>, BALATON Zoltan <balaton@eik.bme.hu>,
 Glenn Miles <milesg@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Aditya Gupta <adityag@linux.ibm.com>
References: <20261216220106.1475167-1-uverma@linux.ibm.com>
 <20261216220106.1475167-4-uverma@linux.ibm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216220106.1475167-4-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231d70 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=5flpR76JpD26t7iS4CgA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: Py6fjFQChRpMF5P1OgoyNb2J2jdV3VUq
X-Proofpoint-ORIG-GUID: Py6fjFQChRpMF5P1OgoyNb2J2jdV3VUq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX+WBZTcNCkkZJ
 OKO8wGNwDTvq1QB6DQwhK2MiMinIasNuZ9S9FvISkPj4PQA+kM6vYgECBe0wIIboz6K3Es8dhPn
 OjYi+oV1/vpdd6M77+RtB2xyp9MMjNyxCHV+9t646E/w0ZkThJ0w1e3OxVtlLjPoFBUFXpFd0bv
 Sm9NU19dJorgNKK7qZTLXSV+Fy1sXx0I/KVt8llZ/+8khSkTbvNa0476LYctiQgzqSEwPqSoXfu
 sAAskDmiM9MvDMWThkPU7eNP75GB/CosbtP0MK5XMVALsoulxE+hQDNduaqUtd/Usaw9DFhPgm9
 ylo5nI9h9oE1DD11q7ZSUtvP18rwGqc57OucZsBLySSpPTqErfoEF4G+6eiAnWseiuCp9uysXRz
 N6pnlfjjw7mwDoCLqqnxmGBANpkqdtQ9vVS4eEm5GkAj4Y0nV64pnyUd3gAIFkzZyGcpPeGfdAA
 4940vYrd+pcbXOFPI8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfXwNrflrNam5zn
 alIi74Sx19ZIHnzPUaN4Z9VVCH19UUqWXpNF/4xpfzaldaynV5bmWQ43TkCTS29XvUhARjs0a7p
 V20ClbMinE6Vz35lUrlnoNrQDgwIfkA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160093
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

On 12/16/2026 2:00 PM, Utkarsh Verma wrote:
> Replace the conditional compilation TARGET_PPC64 with the target_ppc64()
> function for selecting the PPC_ELF_MACHINE (used for loading ELF images)
> for 32 and 64 bit ppc targets.
> 
> AI-used-for: code
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
> ---
>  target/ppc/cpu.h | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

