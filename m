Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A01E606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R9dwqZw0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ANxJLXRt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYhU8-0000Yu-H8; Wed, 02 Dec 2026 05:22:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYhU5-0000V8-TW
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:22:45 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYhU4-0002xj-5S
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 05:22:45 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B26p06W267771
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 10:22:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GxMnJyb8UN3hZL71NYNmUfxTRmuQyJdWSi2E2MlLMZo=; b=R9dwqZw0lTXiLkuz
 PB//hXCa9U98ZQFUYXPkiviQghZwI4ZSRlYYwl5taStHRuugMhCHDA9qimkoFdbH
 EKNcmlZbZdk+qS+PYiV14zaS1SiuBKXYRRZd00imk1xnTawHLS4INYuwamgDvk5U
 0eQn1hgXNPoURL37G1k+eA2D5z0q6+OfiapWuXlteuKiCEyrK7F14WWfYvZnVVmj
 63hOhqYpuNSjQ4qVsu6ph0zjjhvC18QceiBjIiKdqx8HdC0UOGnfLyTYW9wMiPoH
 yoEXceCRFzxYtNNhQxyLULvvTNUXGY52wHF2McJ4eMhl8x8joQoFkCCcXzqTcwLg
 EkjOQw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax3fxb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 10:22:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f2373e9b4so1517343385a.1
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 02:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796206960; x=1796811760; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GxMnJyb8UN3hZL71NYNmUfxTRmuQyJdWSi2E2MlLMZo=;
 b=ANxJLXRtizSYwc5ZOhZ5kgM3OUilMN80bwXZRs+y04b2Go0ccHXqqiDo0GZ33gVexd
 sCidDVvTlh/VzMMQj23fnWk58PV/2Pn5X1XVw1jiMPzAUrZnnbIz27ISxiCwDtggo+iJ
 W0psniX0URLhw1wN//tzAJUGe1SivceZOCZp4daK3ctqDbOq6yxc31URQJrytz1KJU8D
 zuohN+ex5E9JK6TfvznNF7lG2sJvWvy8QoSb8tO8msRKpdXgiqwOsNMylD+rYFTWyf1m
 9muSgqMFEkZ9ZkTTZrL9ykW8c4IxXzQhP7iOKwJCvAy6B1SvcAGg9/mNgBvmpQ9ZbLE3
 hfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206960; x=1796811760;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GxMnJyb8UN3hZL71NYNmUfxTRmuQyJdWSi2E2MlLMZo=;
 b=d9xVbt6A4rxLUTBiLaYjiyYOT1UmbrJeVnEVx8Gpe2LXk6SaHBoLF+sx4Zy4Fl2C5r
 0juRKPgFz9zdltFiO0ZAp/hhSKC85pmrl6KJNzw5b5hr6IA8goIwQXKaxuAAzP+L7lR2
 dZmtNjqCRehT8rJjKmFdqTiQovXCsB01g0Nb20nKOPTtHqZKJViVZABF3IK/tCOuRVxT
 doQzqu3tV+ww96H6wBgDWstpajZJRfWO0W90bKjCXhQGfUUnDNVaMk0qDo3nVEm4FFOb
 2guYYHb4enGe0k0Pmt76F9VpHqMiQKI8UbZaIjdu/m02ZoDtNZ10LLpkZnrCeEf/NBkZ
 pTsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEldm4QvnsutPCv6VIoYKaKPcg8l+/EpqatAtW5a8c9jN3tIc/gaqyByxMYspDG5hM9jA/Zv2Y5rSqv@nongnu.org
X-Gm-Message-State: APuU4Z8nxV9fDh7rU/Oi2SHeY23fEA0awRLFUvwrOBvA3ovi4cOqM209
 zv8CKwaI+mpWAvjjIDbbisU8fz9qmygMWVyTEKu+jPXTuOTxmtVCAUmiXbdrsPaBis8CZ1F+HgF
 2tpu8NTAWDpQAdQKwBNpoaw5QBmEuHuAj97Y1GjnAwJk7XCdrybRSn1U2wQ==
X-Gm-Gg: AZFdTZe+BHXShdPNLiWaSB91AgB40oI9UQpZyhT/dQtJMkPhNWjfXopESvSl+S+/gIl
 4LIzatyIYh+2+YaI+NTCdgChf3VPf0kOeYdSLuELl5LJSyGxlv2y/L+wEttJY6FHSwnOkGeGnLH
 tpsZLchWIM2I26U67de3b2vIaM954tpcftF5y7tXL8jh5f+iBjkpOCsQfjQtyBMeDIxrcNIj/Eh
 CogaVUZiD1lUF3h2gnuSltKpTt+kc371J+ss5ckCWXYdPsl6NTZHVaFfkLflZ9wk7QlJArNKND5
 C8eIgvEAoydtqmfOHXMvj2aenUjB0T66xe/KDjDcsFRzb2ncPoqJgOipmn3pqfV9kh1XXp1ZM0O
 AYj8wdJMkqykV0dre++xYtW+Wnn82CC2CgSP8db3bW2N6i9W+YYRFEqLB924va+0f5qe8gSDAb7
 DwH6RX4Vh7x0/lF6tlLiDDm8IvKeLhww==
X-Received: by 2002:a05:620a:7209:b0:949:ea91:b4e3 with SMTP id
 af79cd13be357-949ea91b849mr4484078285a.50.1796206960127; 
 Wed, 02 Dec 2026 02:22:40 -0800 (PST)
X-Received: by 2002:a05:620a:7209:b0:949:ea91:b4e3 with SMTP id
 af79cd13be357-949ea91b849mr4484075585a.50.1796206959635; 
 Wed, 02 Dec 2026 02:22:39 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab9cf005f2sm64054379f8f.45.2026.12.02.02.22.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 02:22:38 -0800 (PST)
Message-ID: <c9a14633-ac31-4857-9d3e-f6364aa0b96c@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:22:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] hw/i386/vapic: fix a deadlock between vapic_write()
 and machine reset
Content-Language: en-US
To: QingboZhang <qingbozhang@linux.alibaba.com>
Cc: "richard.henderson" <richard.henderson@linaro.org>, mst <mst@redhat.com>, 
 "jan.kiszka" <jan.kiszka@siemens.com>,
 mohamed <mohamed@unpredictable.fr>, qemu-devel <qemu-devel@nongnu.org>,
 pbonzini <pbonzini@redhat.com>
References: <20261026162118.60423-1-QingboZhang@linux.alibaba.com>
 <a692e4b9-16a5-48a9-8d0d-78b989704874.qingbozhang@linux.alibaba.com>
 <a9edee93-9820-4da2-aadf-c2271e950021.qingbozhang@linux.alibaba.com>
 <57b77d78-8c25-49f6-8480-626c716ccc20.qingbozhang@linux.alibaba.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <57b77d78-8c25-49f6-8480-626c716ccc20.qingbozhang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX17tvCqOdg/6X
 umWayrnLKkka3Dt1Dj2Ng8MIDB4buwtIDaFgASFLIcbifREc7GAU8i6EhFOKSC5n1p4IKWm2a9R
 X+zzIJof7xjahVVICFU20rAlZkZ4u/0=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0ff171 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=eHZeb5i2OpkBmNSob44A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: Xn6DMlzyI_PhVRnh_wuQ_VVFFeAUP5KK
X-Proofpoint-ORIG-GUID: Xn6DMlzyI_PhVRnh_wuQ_VVFFeAUP5KK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfX0j2rnCA5Zir4
 Czp5Qsl/8CWlHFO2/+ltIvCv2xKdZ7knN7FaJygahul9Q1+47qeqdd5bhhQf+ukmotoWSEwiqwk
 1fbTcodT0oEqpfGuq46VZgad+zns15bayLfVc4a3AZiMiXwAvlcbf1D4nWndgYFgzgeI6n/DwOm
 a+qgLakemucnhf9ftV0gyL/XxeK9lSopbTED3UkVN2wCBBubp0OJlwKD9Q56h6OZYiZS3p11eTo
 gprKg+oHAOabrBIlpEizMINGp/3VLJKqNWbzTC7M146aRldivpJ15M5VdeiTpx31yD3nRwX3Bnr
 dzB5ZmnTbpZle30kO1A38nfgsLnDjQZQKzhBFvaIR/gd+hU2P6wjW+AlubjF2HcsrfR46fjXIU5
 Besh6MLSA3uTLPhrbUUGd+nJ7STW7BSrwRDsY2wFFu2DkolyouEZjG6ct+g+UYl9xrMickl2oj6
 TT3xNgZxOi2+yodmyTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

Hi Qingbo,

On 2/12/26 04:52, QingboZhang wrote:
> Hi Philippe,
> 
> Could you pick this up through your hw-misc tree?

KVM x86 belongs to Paolo (or Michael). I don't have the
same set of guest tests, no enough to trigger that path.

Regards,

Phil.

