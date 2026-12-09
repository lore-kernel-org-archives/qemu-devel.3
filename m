Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F4B606A327
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 18:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZmVtlyHX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aqf8iOvg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbMEJ-0002O8-Vj; Wed, 09 Dec 2026 13:17:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMEA-0002Jz-Re
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:17:21 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbME6-0006C0-Kg
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 13:17:17 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9EdmK41658297
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 18:17:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MNQJqV+D331E6pIRk67fvPM6wLCz2bBZJRM6TBXJL8k=; b=ZmVtlyHXgoW6/4hD
 Nz1PB4QQP0lwwoVD7QnHOgLR8WngR0Rolo5ENvZ8gb3yqdqI+6X73taEYYmHdCTL
 HcgyvRl3JLIHvGG12YAy76hf1aULGgxWUCn6XiaOUgNxSBqaTXI1etiqYMed0zk+
 YMjtTITIdnuHfwDag9LSoURTsjc7bcP6nnf5UR+BkefB8mZ1RZGItXAS55lxP4bk
 xaPFV9DzZ8yaQsrhszbxIr63Gzanyvvgq74vSkFQCZJL8CBqMP3fYhAsbzeeLwWB
 7r/zZZphLWIEc0cahSGiFn544wCoEYzqokZUeAZhRjWV+oOxH19y137JLPjNAB6H
 JkXVeg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com
 [209.85.215.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv97gr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 18:17:11 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id
 41be03b00d2f7-cdd77f53db5so693146a12.2
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 10:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796840230; x=1797445030; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MNQJqV+D331E6pIRk67fvPM6wLCz2bBZJRM6TBXJL8k=;
 b=Aqf8iOvgwJlsBUBZflSRW20gJtUJZPpm/blikP4Ar89LbDUKcySkvPyC1nQXRthpIn
 Eku+TpTvmiuKYBP2PGr6N5Jd/sZvu3Q1+kqYNvhOLXCgvI6arrNCmIoSXN6aNDcDl/Nz
 cs8xVTO9zYKzs9e/c2hdKjhUCkkgzVLzV6WTYZjbxE6NlE/pBv9IQSa+1EJfeef40VyY
 AMTQcoOFTbaG8pIXJmHGARBzaD5nZm7tyiY43DinApdKwTUxPrWZR+ggwWTYrc7Ugoz8
 9MvGDQ7NSWOuTiVSDtAFwMMrzTHx+Okk0rob6HicmCWvgpPrM+Yb8sM1EO/fOv9McekA
 wUUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840230; x=1797445030;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MNQJqV+D331E6pIRk67fvPM6wLCz2bBZJRM6TBXJL8k=;
 b=oEDcOtkA5HpK3IHVH2DHAsA9h0k1fEqYHT/lXuISOGj6YJn3G6bupziWGYpfyTqFOW
 Iow+I2vrGjmanxnLIhzFn2oVRddL/761xFANs2ESgcspIGqojt+DzdXWDtmDtLf2hfX1
 E6woS50r7/hUmbBgWcf7dY7OTz4Zhl/a13dsa+rBAdLPLWh6bZY4cNt8Voei76WFTSZA
 rVACuJfhkbUd2NxQxFgVflHmMB5ECa4ZmkU5cnz2yt8mHqm4ts323MbmaboPYWYKzvvQ
 MvBNom13sKsvFCSaDVCWJT9YpgawrumRLGswkbAQZvv36MwBHHLykpdl2KB14z+61lji
 nPfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHLmCATt9cWokCsXhIc3X3nApLKeSh7CjDjtXZI9gfYJMtGE+tOjFNV1vOJpssQ5vUh/YhEbjOOTRQQ@nongnu.org
X-Gm-Message-State: APuU4Z94mLwlLWMDLmZ63xWh+9g4UkLaE2QJEYDdzQNVJYnC1bm4+FKk
 LDE3/FSQ2ZuvjI4AF00OIDECyyFD9OLXyB98YcM6JN92VNVavxfIHeW+AM1C+FRO3y+DfzyjN4f
 mXCnYgrAi4ZFhykblFtdfBYNuzq4SJ8/ior2SJAJ3lQcJuTdpKn72+0wWEw==
X-Gm-Gg: AZFdTZcg0apptmIJas+J8QCVxBOp5lZ5McaeEsVLht2xSpQs2AuFFM3agvSGC4Ns616
 H3eKtQwyczVCVaUEaiyFgrtl/CH9y8Ooy5IPqTO8Ll9ST0J2xZnpMg80dkVRGfdUKltPdwMKs2y
 6jw3XvX0grKW/ceRqBBRMG7j5rbI4m6CPmQU8JgwyUGqkziAfWg2XTvx9/YH+WUAYwz9bihRvbq
 /TyIqpsTdGaN0wo6GKZ6x0Eqprb0vZnRwIpsKZwWkMooAF8Md6odLaP2UBFUOnZZ4DN9fMeoRmU
 vA1XPJGtvZwBnle1I3gJUlFKQEbZqR0+4EF8FWo8HoJg7p8m2VRCPg07yTX0xdihWmuskNzKbht
 28E3Qysjjbdy36qlZwmBkML1F3O8f1weqWD9LBSVNtgvohM+B5fCwwJwYrQ+Xr5XdWmUrN5T/
X-Received: by 2002:a05:6a21:7914:b0:3e2:3392:53f1 with SMTP id
 adf61e73a8af0-41c572baa8amr3496827637.5.1796840230032; 
 Wed, 09 Dec 2026 10:17:10 -0800 (PST)
X-Received: by 2002:a05:6a21:7914:b0:3e2:3392:53f1 with SMTP id
 adf61e73a8af0-41c572baa8amr3496797637.5.1796840229536; 
 Wed, 09 Dec 2026 10:17:09 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce17475a365sm1932598a12.28.2026.12.09.10.17.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:17:09 -0800 (PST)
Date: Wed, 9 Dec 2026 10:17:05 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 25/29] hw/arm/mpam: Emulate CSU cache-usage monitoring
Message-ID: <20261209101705.000027a0@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-26-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-26-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX/V1dMMsBC/Sf
 lrrFE8YO066GWoU3ozUGNDvJ3n/lN86R1njCGw55IUPBxnSDa6smKV2OskqJlekcfgSoLvMaj2B
 i5djLrKlI1YICwCMywpEIIRa/p3OqQw=
X-Proofpoint-ORIG-GUID: tYOjSaBYqPywxsP1NEyVs__m_Sf6AIKV
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b199b27 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=HMDmSN4WQHnu-iSahpgA:9 a=CjuIK1q_8ugA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: tYOjSaBYqPywxsP1NEyVs__m_Sf6AIKV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX7SR9WxZW1uTA
 OEMrjpVjRZqgTZMeBe+iaBpd6IYxoPFM8JGKWf+KgXRN0kDDhUJQD1/edDIkvykXL9I/n7Tb5hw
 /ucJ0xInqXl1WbaeJtRiukKJE4f5kBJcttqsdUXiTv2DtjwqUH+tBXi7EoeZ2wmksW16VdPwsGD
 L0TwuAh9o4+V1oEFfwZo64FWtDnfPTrOC0v+7H2HbrgxxJZxfENWwF1UAza401nvlRH2VBqhpvB
 T4LTYuzQTyfr4+s/gSz1WtXBpKC1GEjP9kJ9s1DPHM7J8TBXx4loz2/thKP7PBuSkDDdCkouaij
 u2XKR11SWGk1GDZk/L7iaVrMUAy6qYH5IMbLB3xxS4lW6Vc6H5p6qVXp9XpxvlE4x4TlCgdYBC1
 7tSGvIVBu3XyByBcOXIcerRdrZ+WHz39SQk9YFsgzJS13Mw+cNnBP9pGqRQYsYWFmi88ip8LTd0
 mE1/miXfMgBbhwQsfQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090068
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:58:09 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Model cache storage usage as a snapshot: the cache MSC's capacity
> (sized per cache level from the board topology) scaled by the CPBM
> portion fraction of the filtered PARTID, so occupancy readings track
> the configured CBM.  MSMON_CSU is reported read-only (CSU_RO) with
> VALUE in bits [30:0]; the capture registers and CTL capture bits are
> not implemented (HAS_CAPTURE == 0).
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>



