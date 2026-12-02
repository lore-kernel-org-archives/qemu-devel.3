Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E239C606A32D
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lUZVDZHW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GveXjD4D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsVQ-0001R9-5q; Wed, 02 Dec 2026 17:08:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsVP-0001Qu-5w
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:08:51 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsVN-0008OY-H7
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:08:50 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGpNG1316182
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 22:08:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Glgewpf2ZJM0UZXXeEAMsQ/zlvfbk3FBee2ZW9kfvgE=; b=lUZVDZHWW0CH+N6v
 psu2IKeTjt+S2aIRD1rH/83mYsPvr2XhoP3u+7HKk9WCxHQN18SSz2zALPPpZ0RE
 S93IPIt1ycBsTxcpWqsiCzYDJB37BLb2yUQN6omZE9r/dpKxoqRZurJcRLioKZ9M
 qkurCvoSIyNa1ywQkhyhTlZpe33xH12ksiN/0B05+T9YzhOnZdzduNDw3kaqKQz5
 6FrfkU+vFmzTSRStOoClXQxjizfKIQh2d5ASdxiA1/mtZ/aej6bB2+dLsYSpPERl
 mL55cnexLUpHKi6rNwL43xlyJoAo1WzdbLfAm2vXqrsiQ9W+ihK/vHwvpatbSr4q
 Y/zXrA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a2gmu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 22:08:47 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386c3309469so11846772eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796249326; x=1796854126; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Glgewpf2ZJM0UZXXeEAMsQ/zlvfbk3FBee2ZW9kfvgE=;
 b=GveXjD4DIR8vTwNLLSeraMngjDLchmNgMHL/jAoCBEmDnRmzy5RhpVzQp0MH+MHpWr
 7gAbcV4VdEFrjQHDMP9TRxweU6UZ6IH1k5wAo1lVfrkyi5SiZdfTIXHC0dPs2Hw7uev9
 UA4v+6Rwnae3KoQBvPJnUJw4bRol4LcBX8n8w3+zB3TDIkRmsAkfnE+037TKqhluhKuO
 z776RiizSQPUwAdc7aQ4hffx6phn8179XbcaBkG2br96mbSSLoX9aoO5GA3ui18mSUFu
 eNGqU1H73fuRkZEwZc3KB+udsWRSu13nZ5K7FgEx33nIgCWLiqQScaPwl5hHBB082vFw
 1nKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796249326; x=1796854126;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Glgewpf2ZJM0UZXXeEAMsQ/zlvfbk3FBee2ZW9kfvgE=;
 b=PO1MguQjfzdBRk48LoX1OtOQniKBHLLHpB25HRQOG4U+u8bgYc6miDDhDW4eHRi37m
 JgmLN1jcbCH4HUzlLuzdQZiLxi29N5yIiThuZCNlLD0xuS5WvIiX5qYXA1j3IIieowLD
 LEBnO6nqRCMciMe6g4eAir71U2y0cd53m7yikC4uDVCAUFzIqL5t46aW41rDjibKZTIY
 FVZqb87iN67rA71e3AYHDYcrvs71XuaNgEu+hRFieqCMjW16eryoRk+rc8yL0bR5qcmA
 a3jwknZvBFCOPziHA23vAIvdw97RDdoN7ekat/dRmkM00hnc8X5qLQDIv7G1qtehmV03
 nb1g==
X-Forwarded-Encrypted: i=1;
 AL+hErGrWJGPI3bE273lyDivYW4SmfRiL6iq9L2GXLAEf/O8A82woDEDvXPTLCDQFrkh2geqlSCSfgyfk3oy@nongnu.org
X-Gm-Message-State: APuU4Z9Ua1K34cAOKwHFM/UDfVK1a7j4+D7t+gJPMOMcMzMpwp8QiOMX
 PwueiaSAkaLbbiOnsCwiAzvTNqkPTfiwrh7aryHR6Ynepp2PsLgIhMzUjZtCeqr7B6Zn0liHnSv
 aKKquyhXXWurL1PxYdrQ9BR2tEda9IaaJFT7o81g3WNajUWuMD6wu5LhQcw==
X-Gm-Gg: AZFdTZff62zk53gIdptbSe9dzbr/YGpWZlALhnDEESmO/knkJ9AOS5z9nmdONZOkKN0
 C35I68JUnWNUM6Bo7u/pYU/QMj4sYVkCG+8C2mN6Kdl2O6/mngd7guioup8O+QeFFNwlGKw0qlr
 G2eO/jlnhxXsJwwut+ECvSIOcQ/HwGaAmJc4tPJVRO8eRyh8Lp9zkJONxGcVZWZUB6nN0cd15IV
 9JEyV+NLCrg+gz6l99nhtCg7rWxhVXnjDyhS4veccJ5cm5KfxwzimGqw8/OhitdMddu4Ahfy4n1
 RyK2xkeTBYvxOnEmzsY86g8DZj+x2Aan/9A78WzkBEAQcFFjTQWXuOCgDpFk6kYuTCZDxlIYUoj
 Prgut3N+uzhK8ggBHDECPoe9lFY7IVAkqR10cVvR718y2FRH+kxr5yH9nTp8jWJK+VX/fNykAlP
 aYJdWq0g+947U7bemVS8q+1OSpWFokNeaLiYQb7DJTRw==
X-Received: by 2002:a05:7301:7004:b0:386:c5b8:960b with SMTP id
 5a478bee46e88-386c5b89f9emr27495785eec.17.1796249326342; 
 Wed, 02 Dec 2026 14:08:46 -0800 (PST)
X-Received: by 2002:a05:7301:7004:b0:386:c5b8:960b with SMTP id
 5a478bee46e88-386c5b89f9emr27495771eec.17.1796249325792; 
 Wed, 02 Dec 2026 14:08:45 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386f6651e2asm47651556eec.27.2026.12.02.14.08.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:08:45 -0800 (PST)
Message-ID: <7add62d1-eb8d-486f-840f-2ef6c70f2d77@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:08:44 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 3/6] pc-bios: install and document the minivm
 firmware
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
 <20261201214715.3042464-4-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201214715.3042464-4-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: AelipzVfxSeb6Lr611oe41Vfm9Bp-TDi
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1096ef cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=AwzdSVJUJU8dH_JiNv0A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfX33TLthgkC688
 f/GhWTaykthESPFFY5bcYvYvITozRcUb8pJ0LZ5UkCaA3KfQAgDQLrDaLdu0c40aZXPj4LjNgSH
 4w2C1iBALzvCBQlbUutcdEZxFRGiSOqnHO0qvsozIQ+WdwvcPJTciG3vUdhX7C+cx8/YIU76SYi
 oweelBUsphdbPHbaM35UIQOUb0V9wZ1Ld3TO4lCnw7rcX394oY+ZdpWdjpI2oLdjhvnsVe8KAZF
 CB7Xo+q5lsVTPWFrj3ZcG+Qxid5/UOfhrpYKSY0bTEBfrCFaKFnEb1AsTh0UDjbXqh/xTdrLY7M
 5Q9Xb3486cVRCX1DNwBWxpzVHCxdesUo6QqlShgXLHaJmFvNalAYfGqujYByWmL/ASQV8UVhW8V
 jVNCf3jkweU/CvPx++3tBlS3m3ZTIJGafxUjXj0va57EKT0sWZ4p416NPJo+ZIFUQWwQ2Mh1Ul7
 Zea1q7drAPonQe7afvQ==
X-Proofpoint-GUID: AelipzVfxSeb6Lr611oe41Vfm9Bp-TDi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfXzh1e/jAMO8b/
 i7LHljqwuDv+GKBxNTqWv5F4rSPLsKRuxjsWijd5nkQN4OrbAJDUugCkwd7NVy2IAK1+VVGC4ij
 XlJAGSoJhdU/POgSLEXuADRMDVUr5PI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020088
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 1:47 PM, Brian Cain wrote:
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  pc-bios/README                     |  4 ++++
>  pc-bios/hexagon-minivm-license.txt | 30 ++++++++++++++++++++++++++++++
>  pc-bios/meson.build                |  7 +++++++
>  3 files changed, 41 insertions(+)
>  create mode 100644 pc-bios/hexagon-minivm-license.txt
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

