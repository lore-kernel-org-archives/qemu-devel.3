Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6D9606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z0nQf0z7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OStynaZM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdbDY-0001e5-Vd; Tue, 15 Dec 2026 17:41:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbDX-0001aX-IQ
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:41:55 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdbDV-000213-Nd
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:41:55 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLH98w109430
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:41:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CT4QU6kzExY14fyhFa9905RFbx5UXjoWMETc4XKfUYg=; b=Z0nQf0z73CeTkxn9
 gQ4BAHMLMdCC+yViXnthOvAqc3C9VrEKuSv8io0NeMg1j6NVRhYYmtLyWpEKRql+
 /2NU2VtWwh1nJJm6KWv2oa7cwZuDO2SFPzUPhWKw2LAfdbYLW0e6MNfGiceDqYnq
 /Rv793S1G6OURQlR9aIIx0opyFVKWnmpiZsd1hDKGmKCwYsdDbsLOTKd/bU3AcCP
 jZyrpY7cHXaMk83GAYYFfgVFWNYOLPN+t0kZEhuWFy3M1tjg7eUL1T7+Ddfu4Pe2
 ZiW+fdkwnsjmqiyZ6tebYThenrYgkzQgOwGo0yNQgqy5zyloVSbkVBx8CpurntTg
 7JzKvQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3pbc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:41:52 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b42c3dba96so1686558a91.1
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:41:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374511; x=1797979311; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CT4QU6kzExY14fyhFa9905RFbx5UXjoWMETc4XKfUYg=;
 b=OStynaZMUPUTZxqty3AZ7v0a2PMIhj7nipq45TQ1Kmw5fxcHVZJJ4pZgCNaLBos8Vj
 N9LGm7G8jhc6po8y5h7R+mMecoQsq2ls+QmOuLRZV2PrZUTsUz6LY6s+u9Udxt+aCZjg
 +1xyZQraOZ+HeRBMJXfqg9UdAC83VH7JMNIbVdc3SaFunbgXSUuNGq9q0+uLgO5pWBl/
 uxwHtztBj2qp8AKnDoqMq6KLQRWFG3j3MM7zdOFwImG4caKrJLhLy1PL1ixhlVa1iwew
 6HQPTOSOwVXWbXjQ/U1iABSXx6hggvCDXYR+4N0hf4eaxda3ASGiUq52HY1WxubilXJk
 reQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374511; x=1797979311;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CT4QU6kzExY14fyhFa9905RFbx5UXjoWMETc4XKfUYg=;
 b=vSBT1+TiA3uDFHDpYHSXoW4p9aC7k1b/fysRFZLpjkqEjRHcbxOpASCtk03ZkznrgL
 slY8GKvCtkI8hF+p4CO51qcasPCVranTNXneZOW8KGRxRMhmR3zKadGx1Xj0OwUiV33v
 1/Tp7Js7WjHeIla5OgjuTFzIQCSyNnRrh1kNykkn5hox581uwAWotVsuRTvcp4zLqhB8
 +ojuGSyCCEtWioeu/W6jk6NEuOEAttA6vTy9NQMKmyWlVEHxeu6WGXvb0K4CxLPLZLgD
 5W8K0ynv7NUJqazRjHJZ2KiHpdkgOS4AODIeztLzzT/MiHclJ0al5TcEUP3c8w7Hqznv
 FB4A==
X-Forwarded-Encrypted: i=1;
 AL+hErGFMH9iTopeHRrCujgEA5E7etHOhBDgMk7j55Ql5+8xEtgunflSZZPRaTAoOJOTpyxyDF3QXzjT22QK@nongnu.org
X-Gm-Message-State: AB4q+uEZ+HeZl3jadoV2rnijEOwa1qD7zoWwFLGPBiETNAajKujdpb4M
 cJY7eom/+SKSO8VeypUQj3B/ud8MS2dAQblLLTVOwFnISWzSQ1Bq57nNagkNQJHcF0qL/411ZqJ
 V+y+YbSHINBJ+9gJjQi5Qtac9DMeOI3au/dcrMoVgVNocNXzZFKqXKnrRMw==
X-Gm-Gg: AZFdTZfM05SxuvQDCDRuorKhzPirIoIFHuVx1/V+yCA7+XnMHibde7u3Xcyxh6Fyeuj
 b/+HBYfrxlNRiM1v4hjkRzuhrk2pxQ1ZhwEvkLyHP/fN6KZOkrwlQGYyydtgnR6NoEPAjAEQAeG
 z6QAAjxNbkFY45GO10k5kW9MJBE/MuuxmjFQNz3ib9i1RJ/JghBiVP69O00hHtcyNqxdq2Af3c6
 t4qK8lbIv7sxbCAYsNZcXXEVPVSdYch8vzmEwIzklABDQeLyUG0k1LXQe5b0BoUhon9Ih1X2FcA
 cEr5CCaUtq4cWvzi9rb6iBT/XQ/z15mBa0Kf9lx8sjg+4q/jWmOOmeKJnEfGHQW9dH/YslR9lIq
 Oz6pAtK3qKS73XNj0xqVFGFWSbM/JzD+XxVzLZLH6BH6qNLYQhmt7bMilWIx6JLZteMQbfRyxxm
 itRDU3aJou8OyRW5nr1Ki9MvON21Nm/y4e2SM41KPrZv4=
X-Received: by 2002:a17:90b:5110:b0:3b9:4bc8:b1f4 with SMTP id
 98e67ed59e1d1-3b94c944ff6mr77644a91.24.1797374511417; 
 Tue, 15 Dec 2026 14:41:51 -0800 (PST)
X-Received: by 2002:a17:90b:5110:b0:3b9:4bc8:b1f4 with SMTP id
 98e67ed59e1d1-3b94c944ff6mr77637a91.24.1797374510912; 
 Tue, 15 Dec 2026 14:41:50 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b93531d3d9sm6096685a91.17.2026.12.15.14.41.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:41:50 -0800 (PST)
Message-ID: <0da83d65-777a-4400-839b-1af9290e30e8@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:41:50 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 v2 06/10] target/hexagon: add UPMUCNT user-mode
 counter reads
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261212160952.1363423-1-brian.cain@oss.qualcomm.com>
 <20261212160952.1363423-7-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212160952.1363423-7-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXyjoVMBaj3xeH
 52SiCEEiDvihdcBAq4vJlcSU66poWDh0l2CuKDn3yMbB0gWapo5g4IAFGcT70zeWQh2V1EC5ZL0
 d6eThxD9heuns+lQdSuUynGDhOvVOoI=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21c230 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=al63LucZ5tDdd_HwI1YA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: OBMrQSkWGd4MJT3Adv_K9XpQHFeSYAEB
X-Proofpoint-GUID: OBMrQSkWGd4MJT3Adv_K9XpQHFeSYAEB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXw5ZcEEGH4S7W
 PAml/kmpO6JdDYZYDtM/LyrpZMhPktsSptlTl8DlQn6s+7Irxv1nLI1sGHSd2fPqEyebQ8m0efn
 LNW9fxKumV099enpLtDKPmXY/ObPjjneYrDoaxX/zYd8/Adwws2cbcbGFGbTgdTTb/uo8eychdC
 B05v30bDMd7jwzCsxbxan0Y70FvHFnj4EzwUs4brMdfqJtqx73ie1QEwyEnaSxAJuXzEnD2cj+g
 K8qzj0CbrQMMbxLhNQEoycQauHxW+pxLE/VQyjv37j7mVN7zH3bjLsvBUS8kmGAGVKBFF19CeVJ
 bn+GFFV8L+bANWwteyUTefCX6Og8+5D3patruP+RDPwd7S7kWVYSzYjUmXFA7dejmayoBiTBcoE
 4dralqVgMz0miYC2JeRgCT0t6DEz9QxXxQ1yHTUN8PRm+mJHyv0cypFndiVORF1MUcizzQcLw/7
 symguK2653RUWvgBdtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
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

On 12/12/2026 8:09 AM, Brian Cain wrote:
> The UPMUCNT control registers alias the PMU counters and are readable
> without privilege, once SSR[PE] is set.  Flush the pending tallies and
> read through a helper, for the single and pair forms, and make the
> registers immutable.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/helper.h    |  1 +
>  target/hexagon/hex_regs.h  |  8 ++++++++
>  target/hexagon/genptr.c    | 22 ++++++++++++++++++++++
>  target/hexagon/op_helper.c | 16 ++++++++++++++++
>  target/hexagon/translate.c | 31 +++++++++++++++++++++++++++----
>  5 files changed, 74 insertions(+), 4 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

