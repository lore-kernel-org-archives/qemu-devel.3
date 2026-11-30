Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D20606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YIrAWHdI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YN863tAs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4qd-0001lW-Sd; Mon, 30 Nov 2026 12:07:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4qa-0001Zb-UM
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:07:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY4qZ-0007n4-4y
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:07:24 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjwjG2696931
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:07:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 hunJLuecXwhLDAxU7ucFjde2hq+lRrZg+bx+hvU+1LA=; b=YIrAWHdI39YpTn4y
 5YqJ6fsgSuZFX/I/xBEn6rSlc5c07WrJhkxUT2JVKwvHdNeFojTHukdE7D+2y/yZ
 CGHnzbqAaLdVq9deAkde+8KFKUeRCSdNJeNUZkuC9gSzy9XUGSWK2d8Xo9VzKRtY
 JLSNDcDjnuEtg0haFyciGpD0sj8QZe75lhj8TgeubkiYwS2e+H3p5N4c4nzMZfTl
 /7tpOgQAqzNINzQGl06I4TGPNLExXC1qbgpVCCjbN/CFLmWfeW6EUBiOM+/AoXgR
 XtwwBTrBh2Qo8GGvq6Ohfn46+cevwKR2WRmH+H95Ah7koiFDWPsfDbY8V3b2WOJC
 yOF2eA==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com
 [209.85.167.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793hnse-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:07:21 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id
 5614622812f47-4c467e19391so14787814b6e.3
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058441; x=1796663241; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hunJLuecXwhLDAxU7ucFjde2hq+lRrZg+bx+hvU+1LA=;
 b=YN863tAsckK1/u2rRV9I2xU+tdTwdhnOqEbvZ7RwtOadkBejZzxDoffPrnBwLGF7K3
 SWtlok3Fa4DMQU9x+z0OxF0NC1UTcUOGzD1FpA+660PWWj2wKMCQdBTOUDRjQNnm4qQS
 11DKaMina/zerp/p+T76Sa0jEELwWGlsU7v3osOm+5uKKejVP74sA+P0e0YnwQTsp2Pj
 +lSfkrQQnStyDbjv0vo3qBSt5frjKVS/vi9QUGRY0yNyNgRq+amPygU5+0FQz5DnVYGZ
 CkoxrgI1k2eVZQKKCLHeXb2B1kP23iwCETBhBnNBbAS2hUM2Hl1vtUW30QBBQJVF6art
 QWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058441; x=1796663241;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hunJLuecXwhLDAxU7ucFjde2hq+lRrZg+bx+hvU+1LA=;
 b=EUVnO6/kPfHgYh+aSl831af0ZmNLBo47iajzQbkUfd5Jei+iMhUACvpL272U9sYWJY
 IoJE2Ibkuqxm5Y4kebWQcEC6vHIUkgzBOAQxkLLRtU2TA5zvaGewyNtojuFrtRMGdnMg
 m+DK5m4fUJ9OkFvfkSlWR4lUA1fjS1C4HDK0Dg7chYLKRfX/Q5spvQoxHcZjjeTDA0WS
 Uut9UYiZqX6KHNOPNpkJh2QBJ/tC3nu11I+3nNe24o3DBU84oAb2XQ0uxT3sh0L6ZocM
 JygJv8LAfPXnai8kSmu2zSwINrA7/53a0fPC2c4642Sk3SxdozQDv/IUNnzsyBgDNZ1a
 9aRw==
X-Forwarded-Encrypted: i=1;
 AL+hErHsX8Ad/iRbhySldWEATXyMlTvQoMWmVTjP0Vj86i8vTLQqWXtEseGPDLP9x84tZK1dB6UYjI6LFpo8@nongnu.org
X-Gm-Message-State: APuU4Z+9VWYrFImLqdl1RbamLzBeWNAkIOlmTIkm2w76VcHad2YTtx2I
 kN/2klWlbjDcQJdiu4z3la2e8WCadC7OAZd48P1rlLTDj2dgZKfe+zIYJahdH+HiOrPWrp+AlKl
 Cw/djXTgcLCWMI0hDVaBFJGIyiMU31x4pPYDPXVrb9a+0ogKDg2NKd/XE0A==
X-Gm-Gg: AZFdTZdwCZ6cPb3utXxAggwFmf+sjceM6FGfYPNwx+0sm871h1BSYiAF7ePjX/yRaia
 pSBuQmnyfrxNmD/c71Xa+vD0AElW4NCavKJF57UV3LajmWgbjtgv1iAu7RtrEhSGpPNPyorXPZZ
 suCiTmJSY3tooFjr5g6pyFYpVsnz1dbwtaaIcdHO/TOcnzrWmQUjDlCxnfxDeabZ/iiM5BNmDD6
 1zyW3QZL8bniBoYsPBviIBsGr9YQTOutTYBF3SiiZ5t2OyKboaWMix2gpujn7sjLZ5PPaqg0Usy
 R9YRIAn0phKHri2mL0iuOwS+chFnCFLbdOF/jf6oPQBLE6K08ElzTZFRAPKB1W8PLttYtEHdW5P
 9Wxb0ERC6WAZfn+lUPRrJTg3F1FHjHQgNqwA8Z2IYAC14iIk45Plf4rj0HJYksgh1UB031iIYHY
 vVRJRK9mIcLs4b/6Z5B9ILmlYJ1trMYBc=
X-Received: by 2002:a05:6808:e8c:b0:4f3:e98f:fa27 with SMTP id
 5614622812f47-57a09c1107cmr37191099b6e.16.1796058440834; 
 Mon, 30 Nov 2026 09:07:20 -0800 (PST)
X-Received: by 2002:a05:6808:e8c:b0:4f3:e98f:fa27 with SMTP id
 5614622812f47-57a09c1107cmr37191038b6e.16.1796058440369; 
 Mon, 30 Nov 2026 09:07:20 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6ae2dd55sm64345079f8f.30.2026.11.30.09.07.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:07:19 -0800 (PST)
Message-ID: <d9debdba-1b71-44eb-80be-39715be22dbd@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:07:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 0/2] Remove code of the obsolete pc-q35-4.1 and
 pc-i440fx-4.1 machines
Content-Language: en-US
To: Thomas Huth <thuth@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Zhao Liu <zhao1.liu@intel.com>
References: <20261127144059.278754-1-thuth@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261127144059.278754-1-thuth@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfXwSBwsK1aX7k7
 mLK3IR+AGGhhAqnvNNAopZB3uw4RL1rOpRo1Wlc5vFbMsKlVM5B+h/pUnzRfZQ4yA8rn4ByyBji
 gcOCk9KpQGszNzI1iL2qC9qszl0/DpA=
X-Proofpoint-ORIG-GUID: UXVErN2WiNZbn_KlBtVA_jjcq36pj8TF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX3IZbccaA7c49
 Bg6Jlv8nG0CMcgTXuDGVNUPSZDn+tdivVMWmYysEelo06QcjRdoR9RLHkSX6SVUNa7zIfUTJs8H
 nAjg43XKX/ni7LY2xZXRiEWnjQq3GuoSK85c63koEVITf6A4jk+t6yhn9o0548XbEsEXgFtYRnh
 lJn0GJgwfGaBnakS3ORRPDrJRmHypdR46jPuS7etOdjAAs6j2hRJrFjRG56umcwj98NxjO7jrXC
 eJxOLOvCeVKXqhxSKF1K4tHB0zdVoY0BNWaBXvN1Es5HEHbfV7b6aPq2mTnqIXCQ3wpZJj1z/sX
 a8ObTVhnui5A+EEl2GPvEqcBe/gDLrRtJbjodLQNU5cVMgqUFyG23CqEnaxYF3kFvB1cnBI2MA4
 v+7aIESYCgoB1M5gAbC9+O7YitBwy3KxUQ/RlZDPT2hc1Mhg7lC4dnQdI5EXU2FGaw42cGC78U2
 Yoi5D+8Zqc7VX+tWk2A==
X-Proofpoint-GUID: UXVErN2WiNZbn_KlBtVA_jjcq36pj8TF
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0dad49 cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=iqy2AXNE-cJicAMfgLwA:9 a=QEXdDO2ut3YA:10 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300068
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/26 15:40, Thomas Huth wrote:
> The pc-q35-4.1 and pc-i440fx-4.1 have already been disabled automatically
> since they are older than 6 years. The related code is dead, we can remove
> it now.
> 
> Thomas Huth (2):
>    hw/i386: Remove the code of the obsolete pc-q35-4.1 and pc-i440fx-4.1
>      machines
>    hw/virtio: Remove hw_compat_4_1[] array and "x-pcie-flr-init" from
>      virtio-pci

Queued, thanks!

