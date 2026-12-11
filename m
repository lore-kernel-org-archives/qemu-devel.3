Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389E6606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kb5n1qaH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gclry0tI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc6g1-0004Ng-7e; Fri, 11 Dec 2026 14:53:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc6fz-0004N2-Lc
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:53:07 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc6fy-0007Uz-0l
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:53:07 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBH4LLA4071348
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 19:53:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 73z4HLkxOmLUU+qypAQwcOIzyXx92UwfdkquzldVClo=; b=kb5n1qaHvgdTYqCN
 c+7fVNuFirUKBmriYAXxjCnU7/W8sMaAcNTq07bIu3GTA7oERQAoDIJj7psGU+GL
 nIyQW1ecmkoY84QVyGQRjA2odu8DInmc0AtP6KyC0LgB1g7g6/uShMsAMfaPWViX
 2HK5MCmDwgNzWkXR/QKdZtVAtpMo/ndk4ofpos0yULl3YGmLiMe+iqDMgjYotGcq
 4DtPGac3S+zQV+YZiL5vyd9yJIg6netLNTmvIhsHBTvXlJbsB4kYB4rHYlDfqsZS
 FTcTcPw4jHA09MQ85ENKXM2TzDCQ/KOUIikNeR/i98fyaXXbsQ1764YRDKf83EQ0
 tECjXA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8h0md4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 19:53:04 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55e66b88b31so17925661cf.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 11:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797018784; x=1797623584; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=73z4HLkxOmLUU+qypAQwcOIzyXx92UwfdkquzldVClo=;
 b=Gclry0tI4ZOhRg/6dWvZiUsFZWw6eC2/HixVAHWxg5OKjvFvcaph/iLz/lJ6TnVIEh
 03ye4scee6uqzA1BigHwfbsumjG94xzpq82iysR2LUl7G9I5C/mPXbSZSlV7sOp6mMFp
 qu9oJbvoOwssSoAJ3ITkywdLXqRXs9+Qt7y5pwfVF7dKaMRT+aSJQWb3zwtzXP5p1mpX
 +DHGkKu/ahUafls/jiGmLguW5D2un9/rehJChpatl/DQelPPAgXJPjjz5j4caZvdvaPG
 ryZi3rqnzKEWFMAmCm2AIj0DsR6yBNtcUtCNgvoPop4Rd1/PRU2Y47Cf5BziAgAbit60
 WABQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797018784; x=1797623584;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=73z4HLkxOmLUU+qypAQwcOIzyXx92UwfdkquzldVClo=;
 b=xuRJSbrhvsz3iShIlID7bpHKCO1CC1zJEMyaEBB4UdQTXQWi31mpdKIAMNn202qfiZ
 lRMuWw4v2+zuK+QW6xd+cTg7xY4f94ZwHABlIHVHPFcIajQM/D0rVSbq7WbOO+OqeWTL
 L5s3OLHEiDwC4Cel+Bjl7zsIIayaxlshYksGCr+1hg6TurHYuhPZLGtEHf2RpWKbZ1aY
 /b8Myfrk9aYk1KXpJaXpmer9CpHVnKKGKrMbyplsnEqUydPleLkccZ9z+nlWHedPDLGi
 KQouL22PZkARk99/XGMCs3r/2Chviw13vlQIe/KbhzJr5fQShf0JY7UMQ5KIXld2w8FY
 GWdA==
X-Forwarded-Encrypted: i=1;
 AL+hErHI/k1z6CqrWyhubcn8LPGrojNaEccnGydPckITL6Jw1hqyvhyFsGy9mzTK08Yb0C+Axgc/G8n/zHZp@nongnu.org
X-Gm-Message-State: APuU4Z/ip/h+WgYdgXCWJnocRB96DKYiTpPGUs1c2xizQG1wMzi6K/cG
 a+OGBW7s+HdeLEpplVHU4GXP2KYCKhK3VqSHthl0qwJG8znGPfn+iJV7y9ikzcsCoGZ2dwnMFLU
 snVBIncke2g0cuCIANh7RjtLwNkxbFIkJmYAmuERSClyW8Bjkzw0ECEkypA==
X-Gm-Gg: AZFdTZedxRCV8U6LTrfcio3i41yy1jHL1AKszA5E84QbDEStQtsONEaXIrhqqybNof6
 DGe360eGKu1R+tlOxzGc+IYT9bQsVjkDq6n9bJEESv7e670DF4nqc0Af9LhRcaif0z6i34Umhps
 uCf0q213MbwldOeI8ZVXO4AK2r+Ypd+lSmqqVoSB48xHi1/IjWjbGe24LDVGf0zWLrBHa5W8+EB
 lJ+cTRSTAZzsGm8aH/UdRXbZ9RChzIJR5wD+VFMfxyQvN4uWXntmqd3TMxmRG/uQRsEqijXiJNY
 DK13W/7tC24lqaNRwiGuaoSZflxGF9E9XFR33ZPc8mkV7llfgpBra0n1oHslS0HlZ9LxMUtgJ/w
 oFCneibRwm53MDOczgtnxI7IMnBgiNJqoDh6h8fsqgEDUb/zWYV6mWebp7WxRp1Uz+h5LT5HHMy
 c/ym25xFmitLxOiFr7NQ==
X-Received: by 2002:a05:622a:348:b0:55c:6974:3ff8 with SMTP id
 d75a77b69052e-55e991b9a37mr71703581cf.36.1797018783544; 
 Fri, 11 Dec 2026 11:53:03 -0800 (PST)
X-Received: by 2002:a05:622a:348:b0:55c:6974:3ff8 with SMTP id
 d75a77b69052e-55e991b9a37mr71703141cf.36.1797018782967; 
 Fri, 11 Dec 2026 11:53:02 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm76097725e9.15.2026.12.11.11.53.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 11:53:02 -0800 (PST)
Message-ID: <866d1c59-e1d9-4b1e-9277-81a7beb43869@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 20:53:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/hexagon: report architecture name to gdbstub
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>
References: <20261211193314.3297648-1-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261211193314.3297648-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfX9ea0sCFJosFG
 /8Xd3OAqMgntm3hmdXwNqTVaV3k6e/H+hvacxB+gUthTq/T2YlR+HrZmfgL6VkdhWfEnCzYPZ4N
 n4JOy/KQLeqHDnCJctCvd9W/o0d52+8=
X-Authority-Analysis: v=2.4 cv=JfUpPkKV c=1 sm=1 tr=0 ts=6b1c54a0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=wqEgQTWfvPkh1L_K6LYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3OSBTYWx0ZWRfX07mJkNCDzJ61
 7WIbmsUGueR9fuUqHonlaqhJcJuqd/rTz20Pe4yPhFLk6Zq4sf7syQjQY1kFwy1tEnmYT7VjN/P
 8YuH/vaQfXqw3FFjwgBU4hru27Guw6b8BVzMKDfbMMFSfdC5o4wrQycp2lkFHFgNX+921ENXOdq
 CVDAJexT8PF616T6d6N0TU7g8Gdw+BgaEz2AOrFQU6N5q9MP0bWTUwrKi+jq+8Xg2xPQd1Jct/u
 TV/EVRNFgPixhpyJaLLDA9zpCii/tcZdyebgmpLaO3IOgzM+Vqg8Hd5n9ZKGFkv2shX/e75xrW9
 Xpld7BBK8IVbyoYO6ZaW4q4Em8YryjuhPSaTwCI1rbsSuwwTb6deBepANfH4L49ewHOw4x1uy7q
 J7U1pfLjeVJYC7QbWgdBN0ktG/Icr2w4zefj0X1mjQ84ss75UnyFZ0E9o97lGeb+bZY18Zs1VD9
 4YVxwB1hgeNAFUrXrRA==
X-Proofpoint-ORIG-GUID: WqdGTn_D2Xc-2U-6Iw3NDojwcbbU8iUy
X-Proofpoint-GUID: WqdGTn_D2Xc-2U-6Iw3NDojwcbbU8iUy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 suspectscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110079
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 11/12/26 20:33, Pierrick Bouvier wrote:
> Without gdb_arch_name, target.xml contains no <architecture> element,
> only xi:include of hexagon-core.xml, hexagon-hvx.xml and hexagon-sys.xml.
> 
> LLDB only follows those includes when it already knows the target
> architecture. When connecting with gdb-remote before any module is
> loaded, it does not, so it never reads any register description and
> fails with "the debug server did not describe any registers". Stops
> are then reported as SIGTRAP with no pc, and breakpoints can't be
> matched.
> 
> Report "hexagon" as architecture name, so LLDB can use it as triple.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   target/hexagon/cpu.c | 6 ++++++
>   1 file changed, 6 insertions(+)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

