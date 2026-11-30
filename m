Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B16606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BG9v4N+3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jG190I9g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY1Tw-0001nf-CY; Mon, 30 Nov 2026 08:31:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY1Ts-0001mT-MZ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:31:44 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY1Tr-0002BK-6t
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 08:31:44 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUD8I9J2348525
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:31:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 c96CgQJzit7VQIal0mIXkYYGSLbytoJQSaGtL0k9TSQ=; b=BG9v4N+3n/AcAI86
 ZiWpkvYWVUil/Sd+f0X9AleeFIK4LaMK+hsRV3SFdAbpprVTjrm7P9aTyabOquWE
 kYoFXf4KlD61l2iuLrQTcifA14EKt8lzcY2JLpqTIfQqkEhR5l/oCq3Nck2sgri5
 MEECBTUixsm8ssZjhWzuXN4ueLKddIDQo47UEpmbHAb269iCjf8WkfNB2Pf7BjPx
 0IedzRAU4jD5urWSO3N1PraToTIOWS1DzuF7N0Sm0MN5XHFiJr68vqzNEp5axXFH
 n6VFRMQyBQuUg/byChUfuhCIAxBjHCH+gMmDGU60aEWZo0zucIZErHD0+q1qZQwu
 JqqDqQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793gr3j-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:31:39 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-382af5cfc58so1233371eec.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 05:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796045498; x=1796650298; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=c96CgQJzit7VQIal0mIXkYYGSLbytoJQSaGtL0k9TSQ=;
 b=jG190I9gFD78z7DCYBEM+cela2JjMkzi1KmGN2EA/4pQo8IzQZilsCCxfGrc7C17ep
 NlU4aqI7qmEgqn5ZJsTl+fITEK03icl0jWpb8UHhF/9FY7MXiGTLw8kyCuHpOnupv+Vl
 Mydu9/3vkwXrTm79eg56Ydfn0uq4gJkJ3XSzYVipHCUv8moiPAKm0QCw6I8GxOdhSl3p
 AH8cfSsekyrPU5Z/54TZtQwy7G3JGsRkbLgHhdkA3csNwA50K5UUDC0XWTt3XQwuc9rM
 KqFgtOfNa2dmAQXA1bgOx2iSThSccb6w9PJk/B0qXWj+A4FFKRiY6Z38SfxyRuZgVvXw
 dCLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796045498; x=1796650298;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c96CgQJzit7VQIal0mIXkYYGSLbytoJQSaGtL0k9TSQ=;
 b=Sp0AmH0C9bxuJ8Vt0TKIkym9rHBo+b6/GkBALNw2XDUGPLk16Xqf3XpWQxS/k8ONf8
 YsM8As5+FX4vp2/5g8y1kk0wxy8stel26ELuJ7YD8zjAmJGKDiBYI81nKEdPoisVkEJ7
 GRYs7NxSN6ERc4/Y8Bik0lBxnFF1p64rrAt8qjnb6leKv9zU2mecATCJuPB1T8NWJ12U
 9jF/9KPr5gmg4pmYA3BXpOP3JUB7pkOhOJgEg75RbohpnxVERhv4ze5uBCU5w40+mWEu
 OOu3qRZdNcvNRYtaskhCDlr+YARR2iAjwj9JkmPU8nqLIAFqKvL1Ukv7Vt/90WsOdgRk
 3ZCg==
X-Gm-Message-State: APuU4Z8NiaowDoJzHqACQSfI6GmDxOuLkusyPTee/NkwwjJGThIC+6s5
 fgJ1JaFx+FbwI6FN10ts57avwjg77gAJ+1aopVpbVF7AIdlAYGlZ2Ksq0aaxUjfRt9Nv6G1njYf
 ed+k8x8cJkH2xohHBgHHAL7gAqkSUmhUrqcO5pfoEgPCiBTb2De0sDnJpe9lAXEkoEg==
X-Gm-Gg: AZFdTZfa8L5luTk2176lv2+gO7IGH9Kvtn2rfzOW9oB4xLq9CdNPO85SGQ5qrz//kKZ
 MJUvPlNenNtClplDZFLvPg+oWnzGbQHzYZovTThPggSQA+H6EjKu4eif4rdgb+ljoXO4lDJl6jA
 Au5FvnBTts/SHku5eVgKoV1NeTzJZbqhslZHQysYkoKtwnFuPXSQ4zE/l7tXHhXarL9TH2d0Njx
 mghtuh/q63vycm4SEa7kxHXOXZYrVAbF1PXvO+DRVXvoclE9BKdNIVr86knROnWVNLNXPe8SH2f
 PIJ0jbOaMddaUkUmV48uvqal2w1zxw/bzY/kJPumBTKtK2ESWtYjQzy8t1J+vlRY5TcImBhz5O0
 J5fw2ReLiweKSzNrBWYQDPMVohHkyPmtICsly9FTecWPwNOauc8dc0cfjJIs8zH9/nO5g0QjdGp
 j91mx6QGpJpn3Eav3B6Ks3Pwk9acRzym5krQgXp5b7XkQ=
X-Received: by 2002:a05:7300:6d03:b0:375:b560:a323 with SMTP id
 5a478bee46e88-3856c0ce045mr46405940eec.1.1796045497929; 
 Mon, 30 Nov 2026 05:31:37 -0800 (PST)
X-Received: by 2002:a05:7300:6d03:b0:375:b560:a323 with SMTP id
 5a478bee46e88-3856c0ce045mr46405916eec.1.1796045497426; 
 Mon, 30 Nov 2026 05:31:37 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385666e7f59sm105378146eec.6.2026.11.30.05.31.36
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 05:31:36 -0800 (PST)
Message-ID: <8920afdc-b67d-49aa-8bc0-7a60be62703d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 05:31:35 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] contrib/plugins/uftrace_symbols.py: ignore warning
 reported by llvm-addr2line
To: qemu-devel@nongnu.org
Cc: Alexandre Iooss <erdnaxe@crans.org>, =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>
References: <20261118021020.1253822-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261118021020.1253822-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXy6w7qqt4zlcO
 VloUMOZ9V9FI4w1MwDqOBKdnL9K0HdF3fDtnf59SLGl0xZ4pnHQzkINEgOe3mUQd5f0pvExtctv
 2+PAhRAk8lb67w59I6Y8uaO3O5DescA=
X-Proofpoint-ORIG-GUID: aTfq7_8uBJV7hyEIaRgUxDJvv9dNWetI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX9HhH/NJ9OJXj
 ILyxfyP3xkXUfxmSzVS26x158GoW3JrA4M2fDVaQ3AznHEwcru3Nx6UvWyzwGzstLdMU3HtN60V
 tgd6qq/IlZTqRkEJvFVoLgniusaGn3pnqxsHwA6XeLvGE8FAsr8U83rBzCDOUVKFRB/rgvOQ6/Q
 IoAnClEQZSNm2XkeGaBrWDOGhYhzQaRdVJJtb9t2U3pRAyNam1sHdcVk+sLjuZixFnRDgDSc6j4
 9IoJJTHrVrlevAwWn708w2yB/F3npl5dPcXBpc5em1rIT3kdBt2zKslW4go23FB7hfhovEVnShl
 uUf7Q0XhKh+WC081WEjIIwpkSyxGOnTo+sbFwyIVvzRvaqC6DjTAqYEcaIUOz1K16NlnkLDUkJu
 It/on5OePnrGOFQqb0pd34m3ZEpz2OamaFei5jiScx9g9L3eN1g+NnfUlmYtNWVMrT41Cf6XaX8
 bFh9hDNUs/OQw6jt5bw==
X-Proofpoint-GUID: aTfq7_8uBJV7hyEIaRgUxDJvv9dNWetI
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d7abb cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=JD1ZOmdQ_36lAZxZgtwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/17/2026 6:10 PM, Pierrick Bouvier wrote:
> When trying to trace a riscv64 stack, addr2line reported warning on
> stdout when symbolizing addresses:
> warning: address range table at offset 0x8a0 has a premature terminator entry at offset 0x9c0
> warning: address range table at offset 0x1700 has a premature terminator entry at offset 0x1750
> 
> Ignore any warning, similar to the error we ignored previously.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>  contrib/plugins/uftrace_symbols.py | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 

This was merged into master (9cda597a1a3903d090e8e55e23f5b8a859da88ab).

Regards,
Pierrick

