Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923C9606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz1iZWnp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DveXKF8P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYrzo-0007Or-UQ; Wed, 02 Dec 2026 16:36:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrzb-0007Lm-MW
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:36:01 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYrzY-0000qK-9G
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:35:58 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGpjr1316157
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:35:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 7ZKh7CfRp4Y/6EqicanHkUQF+KML7nH/Y+eZOjdPPSY=; b=Qz1iZWnp1Cafeuv3
 Cl8GPuvvM0q3LxscIsPuEXZfb/MZaAynruMyEBjBwB2sKGRqf4+0ZLnfID7jWe36
 mJEb8VZxN0HJWyMRcYOd6fjDYf6bEde5PZ5T+Vqp6wdInT07C8KN/GGsFr7hM5YC
 EJBMdlk3b77lrES+NR5W7jAs/NysJL9Y7zSBqfwnN7Wp9NYPI3CNYRjptoC6iOYG
 hasGlulIawEff0JtF8SDhRItEgWxrt9nSx3ksKwLuJqPYBNgMxJiKh2QRbcfDuaG
 A6a6VTO/uCJxBFafa8C9YbdIZsFNHXAuOX9opRPaqtipzuEChxEs4ZGvex9PUq7H
 almUEg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a2cbw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:35:52 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-3854627c1c8so17585858eec.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796247352; x=1796852152; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7ZKh7CfRp4Y/6EqicanHkUQF+KML7nH/Y+eZOjdPPSY=;
 b=DveXKF8Pd5/86Rch5S1pR7khxOZ8DLpjiea0kXX4OHO0s/qX0jq1dY+i99nSJh9Dsl
 lhSThlaB6Sxbs6Td4i5KxXyfkyHd6vcD94r1LFN3Z8iSmRx4PbnV+ZEoSc439zxh6Jq7
 kJToIfv3/ZJ4bFJ/eqkmwdveTM5MjNrMGtV0Ayo5j3X+Ozco/By/BqU4nrmSPD+cPnbB
 +j0pIy4lK3bcs/CZDq61Ynz7P87C/3w8iycHM+9NKleGof3fNx1CKD3J53g1JIyx3Fv9
 RkUYIArPUFnfANW41Rv0TK9ngs2SMYhyY/uWEIvPdzeDlnbQD4evDdobnsKaI2hs8GiF
 rlww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247352; x=1796852152;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7ZKh7CfRp4Y/6EqicanHkUQF+KML7nH/Y+eZOjdPPSY=;
 b=L08MZvPeWgUwdKmTMR16Mi+L6GytYCAs+Ar0+DUOAcORcPjhsAKE/zjvc+8HIfwd5s
 EmakOZ5jdzs+SZB7Y4oVhiK4abgJ/hnK5wYhQ+4TQ4IkmE11iQoWOOr64zb+4XLv4sdv
 duK/NqGMaEV4yKzSvhYe7cs6gxs/CnECU0570WXYfaX2imEXIb7GFDKegL89wBwf3AGW
 7SfLCqq1Bc7jisOGxCVgFKmjYymbM0OD+u91MzPDtWoD6afbzLcFXKbGNdKDUDpC/k20
 Y5/ZywihG1+IK6polfJwHiwtIAHRtVYt6+ZZiYiWzkxzYMYJK+NsxZ4NDg7uq+ujM25r
 EkzA==
X-Gm-Message-State: APuU4Z8ILZw8KL7w6IgL1fF6h7M/tQ4v2S5XKjwli3c1aB63uUMfx87U
 WamS4Hy9U3+v2qs03MrKaH8jTwpMelCUhCAMU8ozHWAApT3GRJJunLqRM9Vw6rFvFo+w9+xSljM
 n81ozaG6YARACfbkoE+bskFYHnUm4qLba7ZmTkGFHpBfavvh/9LpAqfhX72/FRAu6Fg==
X-Gm-Gg: AZFdTZec+TCBB6QLlfrsT8P9EsYNHFv4nKCvbxq9PRZoRRK7MuN/hBGOMTRNeOyz6z2
 DDHihFLfxiSe6xZ/m157Sv8tyoeAIqMuqplz4INoGjThM+hmzhV2whQiMAI+WlahMROk254Vtin
 MC6hiFxkXM9Pvb+6x0ScJV5X7hJ7NwrRbQf9ah7YvY7jDl3oYfTTLh2XnoxPzcfbuzQ9WGcNssX
 Mp/NOXsnVJQvNO0QMn92aqTggurIjS432/th6hTqQu7/jhJL1mFTFd45CiZUsnuK6QR7uYj9uYj
 KfFZYejUu4/S27GNaOMLOSuTsvwlP7ocLeSVmXxkT1d0iSUrNNlR9ePhsvR5LQMyYkDVOMPDOBh
 YswgXv+tqLN6y/h0R4nVac1t4AegbzDeKCdbQJQlZpIqJ2uOAHU/WVWaOvQDLPZESqtkbCl7QGZ
 XgN5XB7BFXbAUKeG4T2Zh8GwOZGVJzaoOcLRoXb8VFkw==
X-Received: by 2002:a05:7301:5f14:b0:387:428e:611e with SMTP id
 5a478bee46e88-387428e6718mr166023eec.23.1796247351587; 
 Wed, 02 Dec 2026 13:35:51 -0800 (PST)
X-Received: by 2002:a05:7301:5f14:b0:387:428e:611e with SMTP id
 5a478bee46e88-387428e6718mr165981eec.23.1796247351081; 
 Wed, 02 Dec 2026 13:35:51 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567cafec4sm133953312eec.26.2026.12.02.13.35.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:35:50 -0800 (PST)
Message-ID: <c1115f4f-abe3-4283-80f3-96d0f1198e93@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:35:49 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/riscv: add SiFive S7-AD CPU profile
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 "Fea.Wang" <fea.wang@sifive.com>, qemu-riscv@nongnu.org,
 Gary Zancanelli <quic_gzancane@quicinc.com>, Jay Chang
 <jay.chang@sifive.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Gary Zancanelli <gzancane@qti.qualcomm.com>,
 Frank Chang <frank.chang@sifive.com>, Jim Shu <jim.shu@sifive.com>,
 brian.cain@oss.qualcomm.com, Mark Burton <mburton@qti.qualcomm.com>,
 Max Chou <max.chou@sifive.com>
References: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202213357.10067-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: aadZe2aeeB06INuUi48rDWWZTf5V8q8M
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b108f38 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pFyQfRViAAAA:8 a=COk6AnOGAAAA:8 a=JF9118EUAAAA:8 a=EUspDBNiAAAA:8
 a=aWiw1l-37fvUq-CG5XgA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=oJz5jJLG1JtSoe7EL652:22 a=TjNXssC_j7lpFel5tvFf:22 a=xVlTc564ipvMDusKsbsT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfX8vMMlmAghq8H
 ObQeJqO1uSX7cL98T+BsU/6Eq5InqGwUbU0SOxz++qnOjBbBRB5sQm7129PhyL8N50ODM8X6pnf
 0uuqmTVEnn10kgXK4Xq+8BzUym7ptS4dyBi+5NI2n4b1+HqoZZv4BzOWJZLtQbQTo4oCjAk9Biw
 2Phh/OrfCQ7GqRTPvHi5krai3v/Fs+HIdJUVK5DTNpWNrpgP71I7boFzegfHy8dRb/Di2IHbmtW
 6j5FdU4Tl780454zpiBjSMZREF6tYUEeZIUZUqHoUQwgwYMIkcX+ZJcM2MBYDzvD33n335snJq2
 LyHr4JNxcd62ehnaFWWWoTd7iuh4CCh0UFdBS5sWWlLzUXNwf85TPHFMFrzmR3Bpsu8wldcfT8l
 EAaEvjkh3s9AwvljUwfqmSQMJKroksDs3NjdzPBO5XajCM6kC52pLyoGXJZng2i/BMHSu6v4rsv
 YtGn/R1MXTV2pKnu5HA==
X-Proofpoint-GUID: aadZe2aeeB06INuUi48rDWWZTf5V8q8M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfXxvNvn/GvGGBa
 9ngB1BT3/mYoKiP4gcCT7rGjRRC6+nbWfkF3+3nxfgN78WDgg+HoF7mCj+a8OZgTCvoGIRi9yKU
 wYu55Ur/dnCO74kaBas6sRhPrh/7uFM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020086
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 1:33 PM, Pierrick Bouvier wrote:
> From: Gary Zancanelli <quic_gzancane@quicinc.com>
> 
> See https://www.sifive.com/cores/automotive-s7-ad for more details.
> 
> We are using this cpu internally at Qualcomm. After a conversation with
> SiFive folks, we publish this in case it might interest upstream.
> 
> Acked-by: Alistair Francis <alistair.francis@wdc.com>
> Signed-off-by: Gary Zancanelli <quic_gzancane@quicinc.com>
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  target/riscv/cpu-qom.h |  1 +
>  target/riscv/cpu.c     | 24 ++++++++++++++++++++++++
>  2 files changed, 25 insertions(+)
> 

v2
--

- Add Gary's SoB
- Add link to sifive website in commit description

Regards,
Pierrick

