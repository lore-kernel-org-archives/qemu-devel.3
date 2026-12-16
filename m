Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10ADB606A326
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wrj0UPGZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WkL0xpZB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdyL6-0007fK-GM; Wed, 16 Dec 2026 18:23:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyL3-0007bT-UD
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:23:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdyL1-0006f2-Qc
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 18:23:13 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6avX1242318
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:23:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 H0RO0u9wycpn7wZU3G32JhOJNbC/kV/D84JKMuJvp38=; b=Wrj0UPGZ135tW4s/
 I+/j5MdjoJonbhcgZmAW/1n+G1eweQkMLA6FAtJxLqyVBC7ah1lHawfO9BYam1JZ
 NvxosA3gUywIw6BpY8FRfHRNqLbBDDOnmnH636SP0SNdr8GEgd2fup7iwJlAoX4Y
 MMaW8qkqNPgWONRBZlflfNRJM42aRWDfV3V02T/XqUVTHKIpaK6g0WKx9qSheLzs
 zNoL3WHwrLDqY/SZFD71L1Npljm9WNc8QxIfCRA1WESW932Vul6mImxO6bMMl5st
 e8CmWn+MOaMJKdfgrO6Ku2Z63K4NTpvWpypRxA/OAZBjpohkuuhw5+RdyavgAV1j
 a3JfUQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstyuw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 23:23:10 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso102717eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 15:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463390; x=1798068190; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=H0RO0u9wycpn7wZU3G32JhOJNbC/kV/D84JKMuJvp38=;
 b=WkL0xpZBP5ZwFCzvg8abVe0Wu74HvJOqHuUrHqBE4j6CSXmicz0otv3UibnPk20tYj
 7bKlUFT1sO9blztuNlVb+Lq1DcwFwRo3W86Q1YAHzyBn87jqVNGTUu34PfvVuIohozFc
 7W5Y4h5himw/U25pgzFDi28D6wpDaYNAviHL0BdvX84CYUaFw55xMZJ4qxmnFrBS5ip8
 U8i0oUM0Q61AR3eao8YYpkn/if0AGgAfFX8U2xJ7amAWrvQ8Q+bybN50YVZS/jxyjRB3
 9LvvJMDICxXfwviQu1mRm+hU8cKBe2dtG64CQQy25Jrm5z7dzHJBI/3MOZXaJRpboC9w
 P5Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463390; x=1798068190;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H0RO0u9wycpn7wZU3G32JhOJNbC/kV/D84JKMuJvp38=;
 b=QIbsDuIAIxq27ehrDh2hIpR7lZ2JLRexMdJyQwNSx6S17Q+0uoyK0Oy3S7mq4f4b9j
 iV2y1YXRpqt8Kl1/AhZLjYmM5ikVWBTRQlvFhNSrj+cRBBEhj8pffVXwF7oDgTJUzT5I
 wjGM/K2y1ixe0MRMP49FfAEq7eRkJfTHgsTciJzyxgdtBdHwS7/4uOE3NkxAV47/Ubzq
 V3z+B83y3QfxRPDfx1JnxpMvZeEv7HazFeXLOHayErgGtnc6U+hAkgyzySCMTOnpYcSU
 NHG5wYkuuhpaCsWe7JPE+4Zkp5yqXIdrp3h46SjtVP20giJnfbDQM0lbkHcBitgYHMtC
 cQcQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFW6iYIor/3swAeedaVFuFQagh6NoG0wpdhnW1GQnzr5dNNuBOb6RoEiHsmg8S+K9PEGBRQy/+s00wm@nongnu.org
X-Gm-Message-State: AB4q+uE7Rdan6H19CQ5oDxVSQMELJuMOnc9lfJskMj6H0RNSWfUtR7t3
 7hfBqyAccddJ0rXZoNNohFWeFyIGRd+9H3M+/66e5xqyVQLjYBOPapwACyPnZsnTNivP8W5XwE5
 jc8r2BZINHi7ziVKWzCxXvnJHy/YWz6Dwtx/RSPg2apCvrx1u1XTKEUlR2A==
X-Gm-Gg: AZFdTZfy634hx/fW7DDZCnvmqDvcWqbJg3W7O3pZKA8iIaLnZLC6MIy+g9hUfEXYkbq
 SbtMUmTlD92+rjqfd7qMnsOQIaNh1GFQQ+BZC7dFFcXHnrGegISXc4d2hOwO+yldGKMtMnZ9AO5
 oa3If8WHl7cDXpAz4A9JL2DMTkM3tRozL1Od1Cm5YQhRcUKgS0agXk9nJt1ktxUGuvEyVbEc2+M
 vadUWMMdlLmemOQogap2wVb4Cb4lKQh8CZ4QFJ2NfU7WRGDWE/ZQgjOY9N3vsZqaVcMAop1DmjS
 YzItIfZKcWu6mkiKF84AJst8OpOSrTSh1o0kTkjd6Qwt/P37TtacJIThvHaMpQkLwxZNJ6JXMoR
 jVxHEchNeW6J7C4G7ZpriNsK9lPzVZ7Ll/xAWzylWtnXinH6Gio9FoNOys7CbCbYepNRSMsxJKb
 u36AlVJykS1FTN1APSb8T+/0abEO9HlNlDFdQJ329lVjmbzLFjfNR0+Q==
X-Received: by 2002:a05:7300:8b15:b0:386:e571:4bb4 with SMTP id
 5a478bee46e88-38a542d7122mr5657912eec.13.1797463389758; 
 Wed, 16 Dec 2026 15:23:09 -0800 (PST)
X-Received: by 2002:a05:7300:8b15:b0:386:e571:4bb4 with SMTP id
 5a478bee46e88-38a542d7122mr5657884eec.13.1797463389231; 
 Wed, 16 Dec 2026 15:23:09 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f7929sm15084397eec.11.2026.12.16.15.23.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 15:23:08 -0800 (PST)
Message-ID: <cedac73e-8456-4881-8c37-3cd0740a7a46@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:23:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 02/20] target/ppc/cpu: make CPUArchState field target
 independent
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
 <20261216220106.1475167-3-uverma@linux.ibm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216220106.1475167-3-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231d5e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VnNF1IyMAAAA:8 a=EUspDBNiAAAA:8 a=HgZvr1ozhWUe9Elf36oA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 5qNCaj7lJYp3e6vo6ATHTVZAD6iXISCl
X-Proofpoint-ORIG-GUID: 5qNCaj7lJYp3e6vo6ATHTVZAD6iXISCl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX/HYB34DJTbhU
 R/ImH2qEYWEV1cQ68FPxlmfxipmEVoMT8EpHtySpNg1BinvPSpR8sBSbPBfX4RS12Xv/bzCX4FX
 CwjCBcjFyA+BKhfDKxzVLUhM1T93vKbNNzmWJFhBYsO/AYDkpBpPqQfS7rNbSlWsk+vh+ssZblk
 GT3n28stTDivF/giTWeE7j4v0Z7xlR8jsRCMeeLnv53Mu9QbsGC/KPnYVGiZEKRKTdcPC3weCoV
 7Q3VUrE2ZATmSW9rsgN9JY26azKTZz9+4are965XhViKEA6lrxIB20j3BrPLAQAHh7SMxbfudJ6
 CHShyaeP9ryJpMaNJOQ4F+92npia8qJ/aO46JpM2ky2DbAA4o9cqxQBAkRyvSqTc/Sxv/yXSKBK
 g8oXBrfn+Pglud552vi6SBUNnXSGFR4et+h8QmyRB5RbybHzNDWTlMUDOfYRycj2YW7Obwnsjn5
 SW2juZsoSk5STF13c5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MyBTYWx0ZWRfX4K4SooBJKTLA
 tiirdE36zqmtafyXXkEk5MRo9OFlJvcVZ4ocwstp/3t5O+wyGu6d66gx547Z+cxwf0pt6fXkTJ8
 Xfu0SVmxj76Od5YJxF698rqAA26Zg/Q=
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
> Remove the TARGET_PPC64 and CONFIG_KVM guards around fields of
> CPUArchState and ppc_spr_t (cfar, reserve_val2, slb, ciabr_breakpoint,
> dawr_watchpoint, tlb_dirty, kvm_sw_tlb, BHRB resources, one_reg_id) so
> that the struct layout is same for both 32 and 64 bit ppc targets.
> 
> AI-used-for: code
> Signed-off-by: Utkarsh Verma <uverma@linux.ibm.com>
> ---
>  target/ppc/cpu.h | 12 ------------
>  1 file changed, 12 deletions(-)
> 

Good, that's the right direction.
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

