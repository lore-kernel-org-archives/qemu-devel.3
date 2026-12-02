Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F066D606A322
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k9Yb/bko;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O/SgA2jr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYsZt-0002cy-T0; Wed, 02 Dec 2026 17:13:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsZs-0002ca-Az
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:13:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYsZq-0003ab-Lr
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 17:13:28 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGwEq1316375
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 22:13:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 p0ADKQSaSfv3o+kDAoYw9uflpiMWGz9DE6qmwn3mnHU=; b=k9Yb/bko6IPrY7AT
 M8+g0tS7AJ5eqhBRomOlkLzrgGa2n6g4d1kJo2WHQTlEEh8otRkf7azjmEHb8gpa
 SYQAApjxuGOdY3TPlILwDxVaqX5D04rOp/dRa1CozKqDldrL/jRd4yyP8Lyp8T/x
 3VJCbXykvbTH2jkS+A3KyCFXyqEdySNSu2qtkbw2vlgbM5MNft/SRX7TTh9tblzW
 283Uw9hFn14E6noMIduV8tb4qMOWcoOUsXq9nTKqHTtlr9rJi8l6rON45bEQYUzM
 IV5kDLJKzOa0Kk+JT8GMpYzyxMbCncLBMtrcUUYSG4V/tN65cLEeaAYSb0xsO6dx
 RDGQ1Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a2h6q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 22:13:24 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso15891822eec.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 14:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796249604; x=1796854404; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=p0ADKQSaSfv3o+kDAoYw9uflpiMWGz9DE6qmwn3mnHU=;
 b=O/SgA2jr4AZoUV88tnhH31Nk5Aemumh2pn9uUgCxJCckC3s6Wqb/JOx+osw62laFyV
 WwNEFmrqSmSEX27oPv9d0xhF4osVvMsb7wIBO0ZF7pAG+knjMEk6qE05ZMAPGWpZAbst
 8Xc/A5JCxf360Md80tSslYWfDBAfBVTX5AfLdR6vtzJm9aRIBqH0hUAoHgdWjrCNjLgy
 EgTqJKYexiFYXRlpgchK9yfyz12pWz/pqH1oRASDMpipJUhiIQCPoyxR/0Xnvj0nNX+X
 +v8bk/M4iBFfTZ/1TNaZH3r5ui0BAeFf3ZzDub3+2AvBznQgRyAvm1TumjfvGCmtPhcF
 pxEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796249604; x=1796854404;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=p0ADKQSaSfv3o+kDAoYw9uflpiMWGz9DE6qmwn3mnHU=;
 b=pPTsHG5XP7GQoJn/rdkKLcMYFC4HlyCRX0AC8rGlxxuENSgExQQBbtfj46xC7M680y
 b0+qAJlYErCQt6KXBzt1zRKq8/X8HlY5jrrQlR0ZFDIcJxYU0ACoefWROwAP+Om99Btr
 4YW/wuDoSyQu2yuPlp+omSR+9YlYbvopPVxRMTD9UWQAEZ5Gs7BsHvFrIsqYuPvZHr7+
 OcOQ0JT5dByLkYtu+ja+p9CPXG5HiziDXvfH/Frl9EfxGo0qGEjnKxrF+zC/kE/aeGGH
 dnXIixRTQLVpAZ5VFIWFHD/jNm1u2tiEPibTXpAqUUDo+7p5qb1IFmp6vFESg2RhvMfq
 qF2A==
X-Forwarded-Encrypted: i=1;
 AL+hErGiS3oKwEv+XQxWHcz4pGQzA70PiH0M/J6wbPpQXfjVNXPekbs29oKs4nggMedFNmxfDeev6JPG8IQV@nongnu.org
X-Gm-Message-State: APuU4Z/DqUdZT3wzzrtwa2YXdvbdaYqIKqB2EAOMlvv1FgsmEBrci162
 iIdVBjVj6fd2uXJfxnYCWE7yl8vcUfNU3vTDuKLjnNm4RNLUeKEko2VUk9K24qJStYekLFufnQa
 8Ynicv0MAaM/phmp/affSzxn5sQVmULL6Sdio7BcSq33Hn/ZxhrC3e5StZg==
X-Gm-Gg: AZFdTZfPK/1RhHt/ii/YWhkEpyrKiOblX6y5O5wFgEH8QTMEzhZdrFwC13prk8SA7ou
 KdgP6eFOULfvSscgVZsEVvi1P617t8x2Pr0Ox14gYvUf4k1lyhpph+UQaJQA+qRhnRjAHRv7fFs
 g6cWbw7/aeWzHo8b8PLHBjSpx4VaElu9CkSewfBL/jjIT3f6K6jraGYsFbGUtMaf4jtw0djCUgD
 5VrWsTbpdXww2KdOplTOyQIzbIYgFVlmmyWigyVChlPX48gkX3w6tY2EbwslHx0LS5/9qsK93sw
 czEhVkuW9VERjj36v8D5+sxRqvjFEx8OnpIFOax4FamH+3bkixV7dz7LmJbn3TU2abfrK2VMzqt
 QgevOxBgQ0W+mOpqzbqGODS2prSsGgS2aZOzvGr5iUPQyfE9PcFnWMYXpKuf5iomlg/3O8xgqrq
 7cAsjqTR5qOKpZ7V1cmwM7DY5VqKO+wr3WXLNQVzVP/g==
X-Received: by 2002:a05:7022:7e8c:b0:14d:c53a:f6a0 with SMTP id
 a92af1059eb24-1b55689eb35mr42671389c88.13.1796249603529; 
 Wed, 02 Dec 2026 14:13:23 -0800 (PST)
X-Received: by 2002:a05:7022:7e8c:b0:14d:c53a:f6a0 with SMTP id
 a92af1059eb24-1b55689eb35mr42671358c88.13.1796249602773; 
 Wed, 02 Dec 2026 14:13:22 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b562a82b3fsm119367460c88.5.2026.12.02.14.13.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 14:13:22 -0800 (PST)
Message-ID: <361267d4-8749-41e3-b7aa-8e40f149f123@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:13:21 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 4/6] target/hexagon: don't spin on a pending
 interrupt while in EX state
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
 <20261201214715.3042464-5-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201214715.3042464-5-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pa7X4N46Ufa_nPB5d8byTXeEt7BsCdI3
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b109804 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=nFxSsHepdDyr6GhumtMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfX1dRxo+bmL4oZ
 ihmSRcuXlgsNURUPqjEilvHLPcusSSTSdk3Z36kSnqoKjoHHD7CJxDJ7K37eArfPCOLncZAnoGs
 Z1q0reWKqx9Cni+phxTGaR8DZqVzAktAZue+EwTwYbajuLdgczmJVsEj1/9T4byTGLy4qZIXVW7
 vUwn1HJl/p/TdthaxY1wQ9XPlzHySL1L0+A2wHO7iualvtQjwH5NWWs612vVfIzttvC2FL4+l/s
 I+PLeedmG5S0TpdfUT9EzveBCp77Og2vXSjzx3w9bsiZ6rQ3A7itZ1rO/Pe83pmr0hm7swj+5oM
 kESawSHQv8TM1k2G6h4ICjMFBhoExJYvCkpJPHrC9USETdbCKwjJcz3lCGr0ThzYoV/P2rgG7RX
 NwrLxrG4xK8e/JkFAf7bWB0zJS7kDplst3G6Iz1eE6Ujj1oviNI7nhux/QByAr+TpMote9a4rdc
 swGxahnwvXSudRHxMVg==
X-Proofpoint-GUID: pa7X4N46Ufa_nPB5d8byTXeEt7BsCdI3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4OCBTYWx0ZWRfX5WvhOxGgQAtg
 79AUlGRaYmdNVF/qN40uUKm8czJM4gtLB01ARwd2cO+oT4yYO4Hygk2wbiko7iRKIyDwd7dYFgk
 hjEyyroRsanFAaQOP0cqyTTdrO6hJOE=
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
> When a pending interrupt could not be delivered because the thread was
> in EX state, hex_check_interrupts() left interrupt_request set.  The
> thread then took the BQL and re-ran the check after every TB until EX
> cleared.  A hypervisor such as minivm runs its monitor in EX state with
> interrupts masked, so with several threads inside the monitor the BQL
> traffic starved the thread that held the monitor lock.
> 
> Clear interrupt_request as for any other undeliverable interrupt.
> Leaving EX state goes through hexagon_modify_ssr(), which calls
> hex_interrupt_update() to raise it again.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/hex_interrupts.c | 23 +++++++++++------------
>  1 file changed, 11 insertions(+), 12 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

