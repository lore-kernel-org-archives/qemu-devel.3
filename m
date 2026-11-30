Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDA9606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHg6QtLL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KinU58oy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1UT-0002Ce-He; Mon, 30 Nov 2026 08:32:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY1UP-00027T-VJ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:32:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY1UO-0002Df-6e
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:32:17 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUD838A3096748
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:32:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lpFwI9sRi30a3aEV9zYlkl8izspbE/W4U157l4kmmHw=; b=ZHg6QtLLUGrHNlca
 HrRRhLbibxL7vPUxTiisWMN41ViOT1lw71DvY4vFQQL/sxnvxpon/0wsqNn0Rh/z
 eJXhiO/igtjvU2zi82wiackRy2fpC+qgyNwkxDhupkW9raz6cjav6w1cwRRe08Lu
 YD4NUJGMCKRztLtXJAYqgZtl4mt2wB3MUULAQdfTEQc0GaBWvqq4WozKtF+Upp9f
 20148DXzcAMtkkZxzHbae0Llbn7EBYMVsLv/AaYSCiZHLXltISR+VjXJ5lEXxKfV
 3UisaJTNiYbuxhVZ70RNoTlXG/6a+r/VrDRBawId3696uh8YqVxLGJsFXMHmAjJa
 qRZKnw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8aac-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:32:14 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-14373747468so10061170c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796045534; x=1796650334; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lpFwI9sRi30a3aEV9zYlkl8izspbE/W4U157l4kmmHw=;
 b=KinU58oyP0OrKAaK0FIQuMpz/PQdxGmPV4UdrvsfvI/IlqoAIjgQPDROgir/sSmhRz
 g6BsKVS0npBQmgltPOaHuYDkvRPq/wHKLNieQaBe58QQGcHF0jSa1RB17v3GzQHvpDc7
 0cTOnpHrsY1FHrxoQlZ3sPKjg9IwI6UQfovN2Ta2yo8PIT338JcF1FMg9Ixy1vC8oLVk
 43YnIGBJqc4yPYt0rdvaA3zApm5EAvOduoJU7+bIkqE37on8mX+/IOfzn7SbzUpA1Txp
 FCMM/umBkE9U8S2xV1rOikOpZ7/NBdScLA2kgEbe4gaY/Pi35fP9Kzoxtg7HfwOeUfnm
 5Wfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045534; x=1796650334;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lpFwI9sRi30a3aEV9zYlkl8izspbE/W4U157l4kmmHw=;
 b=Ben0PzFbZiE+52j4JO47qC5r8vsTbedN58uwSpHdeao+okIE7lSv0goR0WMBJEGFVp
 I9eQzoY5jZfbKgixKeuBCXoOdLXMNc+AkH+D4HNayL6AOw0cC+8dhUHljRBa6A8VGl61
 YNb9Vxc3HulCVBr6xuRGFXkFlq860UAO0CPUi9d3NzFUga79GpiVtlU+fdff4CsrVmGF
 Cc9F0o3S39CFWi3V0pVszb+u2emq0Ow1Ri8l9SBhZSuvczNsDpkHD8v2v/gDpKviNZ/7
 uMIIPOXdkzJuCbFYbE1zzVhTPDFpto9L0Crzdk/WBfjn9XDpYLIAiPHFp/olgCSCo3iX
 /lXg==
X-Gm-Message-State: APuU4Z+udFrAbcsBq+AH371grLWqe9dPDXm+QZrRLZkVdbmvQcdRBYrB
 6dkJFOirrojTqZnmvxlqU/CCpTPHzmVcbq1k9Q6qoe0o3GRxGzRQf3+v+gZtGbasJAMzPc6M7bD
 76XTmKRZgqCRzU+MJ7Ko4NNK6xC9hIBtnhhdMiy7pgTeEpiozxRF9mcFax7Ak0RE89w==
X-Gm-Gg: AZFdTZfpW397rEs5lbY0Q0HAtdth5/HY6qD2V6ydL5gSiAbr4aUBWtAKi9WAj1r2edZ
 nzd2ObeIeJjBDyOJMrl/VWVQV/HoW/IdoWB2RxMq7+6/qbsnSx54c3+JZl9ljrXBqOmMkwGb9Go
 8wiagZ6nf8H3GExJcxPEtHJek6PxLOqfMmRX/lna66aMhYNviUHTy3kKCvbCuz7DTgXa9ULdzze
 pu871NMHJDNqIJdUBPSNViQpv/2tBe9Sl8rR7E5t0lvRIcGQqvKEqjxzdIiXqGdb29HUeUCJ5uK
 l2Wei4oTUuRRy0d20QmS2cnYS0JmLTEPEJ32SqsMWmvdMH5SDQrfAXS7ZraRuJtl7PkZWoi/lAv
 /CMJqV5ahu4v29bOwqVVxd2KX1/cPJUoCbeWk2NJwKJQ/fM/dltIgsCSijKqMmq2usv3BnAsgsQ
 v0leqe5TxBlYd5woWm6P39pnut2k7YSe4H2kd909t1feE=
X-Received: by 2002:a05:701a:c96a:b0:14a:8cff:fbb8 with SMTP id
 a92af1059eb24-1b5568c8dffmr26839986c88.28.1796045533752; 
 Mon, 30 Nov 2026 05:32:13 -0800 (PST)
X-Received: by 2002:a05:701a:c96a:b0:14a:8cff:fbb8 with SMTP id
 a92af1059eb24-1b5568c8dffmr26839959c88.28.1796045533130; 
 Mon, 30 Nov 2026 05:32:13 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5567ff27bsm91602162c88.6.2026.11.30.05.32.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 05:32:12 -0800 (PST)
Message-ID: <e8a77bc9-d012-4aea-90c6-cebc00877188@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 05:32:11 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] gdbstub: reset supported features on Supported request
To: qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 marco.liebel@oss.qualcomm.com, =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>,
 brian.cain@oss.qualcomm.com, Justin Sapp <jsapp@qti.qualcomm.com>
References: <20261105075346.52926-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261105075346.52926-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXzXLDkuI8GShU
 i/Eo86bJNNVKdrua3/aLG0D0Cn7qT9o3loDOI5jEelrkdbuO5VONoMZ6ZEMDt8g/rdwoEH4Pvuw
 3vbszfgqw3LQwnKNnfsP9xmk7V15c6c=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d7ade cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=CCpqsmhAAAAA:8 a=EUspDBNiAAAA:8 a=lDtavSEJtHVKaDUYZlkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22 a=ul9cdbp4aOFLsgKbc677:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXwwW/S0n02eLB
 N1a7IcjZf5y06Go36J4rXOhRqHwH0g/DnBz0kx/suZDjc5hF7Dy5vnffGb87RZJfnp/IPPhAxFs
 pI5Gl/HmXo8ZDsePAzr3zvbkvv1EbG/MsnqWQnuiwr55eJzqIkpdMLbvSfeJiP4sYEF+yFYpWpC
 yxeSqi4JC37myLiAIK814bserRbzObJS3bvHEyYMufvnKAgFYI1A5Q2g8eIH3fwTn/A3V0XwTlf
 A8A3TSbiDFLFMd5NprBPHCKyf4X95TK0bCyQUjCjJlW+/3xRIh73yqfGhXL2K1MZsv/brdJYQ04
 2346kHhwlr5XwXHA7U8SNCHKurxcjbMC0QPFBodC56EucThGAmV92e/Q2UquXhAQXYYeDVv/1fS
 0I95ph7XJpX9u1YG2tmmGQ7exiTrMcQMUl10or0PWz2lhOK2c3GNJSP/FKXL8WpKpqCz7/LfkhA
 WKd7ZLq+6OorB7Q3b0Q==
X-Proofpoint-GUID: KiDOYvWZuC1Nr8yB0fXGqIS-mf0rp425
X-Proofpoint-ORIG-GUID: KiDOYvWZuC1Nr8yB0fXGqIS-mf0rp425
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053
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

On 11/4/2026 11:53 PM, Pierrick Bouvier wrote:
> From: Justin Sapp <jsapp@qti.qualcomm.com>
> 
> https://sourceware.org/gdb/current/onlinedocs/gdb.html/General-Query-Packets.html#qSupported
> ```
> Whenever the stub receives a ‘qSupported’ request, the supplied set
> of GDB features should override any previous request. This allows GDB to
> put the stub in a known state, even if the stub had previously been
> communicating with a different version of GDB.
> ```
> 
> We exposed this by connecting to gdbstub using a gdb client first, and
> then WinDbg (EXDI) for windows kernel debugging. Since they both
> differ in their multiprocess support, this was confusing EXDI.
> 
> While we are here, fix the same for fork_events in user mode.
> Simplify control flow to always call gdb_handle_query_supported_user.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  gdbstub/gdbstub.c | 15 +++++++--------
>  gdbstub/user.c    |  4 +---
>  2 files changed, 8 insertions(+), 11 deletions(-)
> 

This was merged into master (9cda597a1a3903d090e8e55e23f5b8a859da88ab).

Regards,
Pierrick

