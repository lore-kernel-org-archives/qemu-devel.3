Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AD8606A323
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RoGRaZ0C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bbdoblRi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeK6o-0006Ef-O5; Thu, 17 Dec 2026 17:38:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xeFAI-0000A9-U4
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 12:21:39 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xeFA1-0005lu-9S
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 12:21:07 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8UbF1232677
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 17:20:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4dlw629IStFvcaZ2XLSW0VAFce4yT+B2nagj17eYfu4=; b=RoGRaZ0CIfFeqqw1
 7jnl/tpXHZgobmMbs4NeiS6+vINN4CesEp0ElFPKlYC2s0MafK8RFAYNNy7mwplw
 fwn1JY9/38SiHF4Me2SpAcvgAtL6pFMeIWLsRIqoafmJKRmzTM/h/3abVR2C4sHC
 apR9C6JcQ15lVxGHRTf2S5cqs2eXyik2ROjpDp1d74NuIo8UHgT3K9VswqoFDhOL
 RbFvUsW7FKmmnURDGr94Vz3iRtEGkPj6OMYtNScRpB8rxKkiMQFyYOiUW8kjbra3
 mm89OXY0XbfS4PDHPWDu2X6Ql2isIAX7fcACBZEwqA7KyDc6722aaOmlKFMAkGk6
 /s9xLg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2tbv9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 17:20:48 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b3fd219d07so945748a91.3
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 09:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797528047; x=1798132847; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4dlw629IStFvcaZ2XLSW0VAFce4yT+B2nagj17eYfu4=;
 b=bbdoblRiYc1VAWsC/uePkA9+FIpbK74lUI8L7VrxdDYheXeZF/AFCNY+TEExqrB3NJ
 7Enh/sPo+fcvQ2nkWNtOmQGmX/RIBaKFysfWcNiwFKeiDwYzXtUYlTi/l6Msfvvd8t1S
 XdztC5cCUov4qpB14DHd6xa8n/vF5uUk8iZ9VdeUEAyX1B0q3IYgKqwBlmVBUmveLt4p
 UGwzno/ukSKWeoPrheOzuL0TUEDpCP6AidJAMArFUxJzcfzIdohPoRqx9yUKKLqwUSAB
 dyC4EuDaXwgh4DfoK+cb4ziIH0Zkmb8eZNNGgPwOPDrEDXKpfTyC9KURfDky1YQjGn01
 uMOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797528047; x=1798132847;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4dlw629IStFvcaZ2XLSW0VAFce4yT+B2nagj17eYfu4=;
 b=ThpIVKt2DrCdWN/YEAtCsZqPIraoXS9IbhNa4q8AaV6fwDfA0woSJLGDiDiACYdvtv
 LLHlBl7JLbyZbuQ1F75HBd/H8lbMJOHNaGgZqAMNysa4myRBPf6J6mvN1WV3te9jLmOz
 q44y+WH12flbG8ZdP7t8rSgvleFB6CMtPhiKDtsPcoYBnvTFCBYXxHCWSyLp+M8kNuW2
 geHWqZSw9Zh4QifRkZBVh+YFkPp5MXHqdLXAu+tqv/7pBDJ+9xbhk0oS9/5Rc9BImeVt
 yckEjY595MCgGcSE9XIqmVLWiss40XLGaA9E3uOigwefL1zHhfRXnF/DVT9i5CjUOvFe
 HJ2g==
X-Forwarded-Encrypted: i=1;
 AL+hErHYIKQrLDHkDvxPcdSx0zEkduRbS1YCFNMv05nIL+sqalyA44FbwNJzJChhMltwVTnjmLKlVbdTiVKC@nongnu.org
X-Gm-Message-State: AB4q+uGpYpg7k0rsH7F47aWvJoDslibkb3WPOe8xYObILQLpx83bvUN0
 zgohWtdFJATjJFfl72Kp7xREwMQYSLdYGNUHGkkwaPHEhKdK4Uly4C8CuLFef2ZCWnwN4SJDoeg
 Z+BbOFd0lL7dHTA3opRUqj/oxJaSXOrmVS2VdTLPKnxxkw8fWprDPuOt3qg==
X-Gm-Gg: AZFdTZdMStQeZIhfGMRCQ392T3uex5g4lzs+tj8w3tPtntTDUgkn3C0Wi9ZYofRhYq5
 v/azTB4ECKzT+xnybdC6J0ea4iPyYOdQ8AXt6ZuMfYaL2hs0c7DX20WBekX3Wf9CfBpVe+vOu1j
 yAe9IHHozu/1sg1FuPEFRBGA7aTmBBCw3Iwf+1e4uwVJqWDPkhwBLUePBJWRX9MntoFApDmcLjC
 IppCuC+WJkhTJs4jY1BOmRMoub05GzKVY/mcbLBQewWK/TioUGpuwMIpWlYWCV66FEwe83nWhkC
 XqEkySoqIsJ9sKeMLilAPyS9qIvbzlbLTdHWvzD6+VIOis8ga0rEbi5Pqb6rolGfHlGJ+m3ih+M
 6aFdfms2DreBH/M2pteAAaXwE3taWRYwzmfnjolESgHmxfmFS8HyEQZ6GKittRL3T/FJaJug10f
 jV1gdfeOFJZ9c62oKeYbBnP4Zj2QipvWXMs1oW4vUv
X-Received: by 2002:a17:90b:39c5:b0:3b4:ab19:ae09 with SMTP id
 98e67ed59e1d1-3b9702df593mr1713893a91.52.1797528047517; 
 Thu, 17 Dec 2026 09:20:47 -0800 (PST)
X-Received: by 2002:a17:90b:39c5:b0:3b4:ab19:ae09 with SMTP id
 98e67ed59e1d1-3b9702df593mr1713871a91.52.1797528046883; 
 Thu, 17 Dec 2026 09:20:46 -0800 (PST)
Received: from [192.168.1.169] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910c7easm227518a91.2.2026.12.17.09.20.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 09:20:46 -0800 (PST)
Message-ID: <a1902f4b-19cf-45c2-b3d9-3cfc501a48a2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:20:45 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] tests/tcg/plugins: fix dangling key and free records
 in insn plugin
Content-Language: en-US
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Alexandre Iooss <erdnaxe@crans.org>
References: <20261215070818.2156413-1-liguangshuo@mail.sdu.edu.cn>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
In-Reply-To: <20261215070818.2156413-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: u1ogNyX5z5u8Flc0Fgc6ipkQU5_Z3VhL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXzYnmWQqN8tC0
 iQ4gYSxGQg3n5vdNYgUw7E27+XqsrpDyB12RT7EviZvWGew2mwRWFNFICmItJgo2MmEM70662vD
 99wdCCA4XL5eXJ+B8Ig+JaAkoxQjaBs=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b2419f1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=hPQ-YMyZT1DceSQ6y2UA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfX7NgVgnLMWon1
 ASOYGAlHl+Um5EyFGAXt2r5J/DKszdDu0MPl16T2rQiyWPmt1A5MGPQvUY6nA/LxVD4IQpW7I5e
 GogaD+gKTtt45uBgOfbxrIwT6wDFAMYJFg0YH8uuhXniQF0YvlqBYLk1YegR7uD1sR+FhdiRBcE
 66p6G5Jr8C5lOnbFhuQKdDLtUT3XnGJTRZswtTQ7VxpGCOokS+E5wPFGUpcVbmoCaKxLn9Qji4k
 bwGxl3ivqvtJhQ14ecIuaacZEboPW9oFMLqk5EHcHunTqot0KWbzaeKlzE1k3v0ES18uOB/81/6
 1n0797Lu78h+2u3gk3uGNavNdjFM6h9Ykwo5nghonJb4W3oDUZ1tUSQm0HTMd6FsO4UYD7PwifX
 9yAeHoHkMT4F+2b/7Rdd9V8v90OP4KT4h+N3n6qbk9uJ2+//7MfSJCjqVlfwkeaL7nwTMw5EDbB
 pJ0JTNsqb4MHWp1Ycxw==
X-Proofpoint-GUID: u1ogNyX5z5u8Flc0Fgc6ipkQU5_Z3VhL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068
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

On 12/15/26 12:08 AM, Guangshuo Li wrote:
> In get_insn_record(), 'str_hash' is declared with g_autofree and passed
> directly as the key to g_hash_table_insert(match_insn_records, ...),
> where 'match_insn_records' stores the raw key pointer without copying
> it. When get_insn_record() returns, g_autofree frees 'str_hash', leaving
> a dangling key pointer in 'match_insn_records' for subsequent lookups.
> 
> Steal 'str_hash' via g_steal_pointer() when inserting a new record, and
> initialize 'match_insn_records' with key and value destroy callbacks so
> both keys and Instruction records are freed in plugin_exit().
> 
> Fixes: ee3878bda105 ("test/plugins: preserve the instruction record over translations")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
> v3:
> - Drop plugin_flush callback so saved instruction records are preserved
>    across TB cache flushes (Pierrick); dropped Alex's Acked-by due to
>    code change.
> v2:
> - Free keys and Instruction records in match_insn_records on TB flush
>    (via qemu_plugin_register_flush_cb) and in plugin_exit() (Pierrick).
> 
>   tests/tcg/plugins/insn.c | 17 ++++++++++++-----
>   1 file changed, 12 insertions(+), 5 deletions(-)
> 

This was merged into master (606976498bb783c4401e0f1d88adac4f4c26210e).
Thank you for your contribution!

Regards,
Pierrick

