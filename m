Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166BC606BA4F
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOSmDanr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tzk43sZQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfiXa-0002yj-RQ; Mon, 21 Dec 2026 13:55:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfiXV-0002sm-Pv
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 13:55:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfiXT-0005ku-5m
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 13:55:16 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFSB0o2884664
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 18:55:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Sh0PdnNVZvGrHuC2GDqMfSqtwyULdgA6h8+JgqM+tP0=; b=cOSmDanrMeMGBwuS
 mWIuq1AD6ITNxqa4GkGmf5woF6ZXXb0x6ODPmCFYFGcToQtRAlN4iDFKVtNBYE2e
 aKAhg3qgp84jcQNXVFppkwrn2e8TjGtCWmlvrskrZyHKxk4qbRfTyP/D+qF4IXam
 lRMM0FZu/EEp8ySUPb1imY2qjj09my1P3/LxdWhOFjzllnbCKGdrxwbly1gVRpU4
 GEMaQYihy40750f40bzeNYf8+m66YGw6Nx/JjhZX16bqL/YxR6a78H5XgiSWkpyL
 QYMjgGel1IecAzGUEzqNk62CzeD6FElHUdLWsiLnTe0KevChYFKER3s+i7Dv7Qvx
 /AkYkA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1jakb3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 18:55:12 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5fdc87a7eso4533034c88.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 10:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797879312; x=1798484112; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Sh0PdnNVZvGrHuC2GDqMfSqtwyULdgA6h8+JgqM+tP0=;
 b=Tzk43sZQCLEGPkYftV6mlDl3h78/R94MPoaNZs7qUrXgYUE7rKUIlX2npdypJQOZZU
 n1ks2xdKlnVkpvg6rdvqqvOWenHZ+pjy6B+hB0bzXDbCSr1UepnDDO7Se/XNNqqokb8J
 BSw0C7vhZO8XJoVBfAmUEsu/bPFRHDWjcw/EXQdP2E+3S2tgdxCuC/h7l4wyqaKDMnvG
 Ub1UAT8881QfOUUbS92+hKlbz2T7ySWcPDgg3HkkvdbmIBDj0s7Y5fbQwH9maVsP0PCM
 HUY7pMnq+N/xT6fGxajP3JLgddX2zXiacw3ZbJNQ5OEhlH//b92Fk7CkUcDAyvjWuQNy
 JsXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797879312; x=1798484112;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Sh0PdnNVZvGrHuC2GDqMfSqtwyULdgA6h8+JgqM+tP0=;
 b=koZ0TAJ1Cd+HYLoeTyjY6sSEo4IamQTCOZ68g6RxmXv01c1seBQJmeJFMvxVe4Nh2U
 NTMlnvZfztjpY30tE75tQgE8KQMO2NdYWHIBxQKMkGbzC+wtHa4PztKqr6WoG5rbKEvU
 X5troMuLO5B8spmaRrMzqXseXO+6ckVwhm6Fk0tu6J2xihwQL7ZivWIhVSvL4Ziyxj3z
 Q9hkBZt3juRNdfk1O/uZQBSerCBUY1wivSr+fQPQWkUtrfKZ6IGpXbji2cnGvESiBOFL
 Sm5K6NDXbTIYaG20sn4EBgW5hTKR+L6HWJjrau/wDhQvtWtOKyXygeKINfhLgI4CSdgQ
 Rrpg==
X-Forwarded-Encrypted: i=1;
 AL+hErGQ5blG9fYh69HP3qPNroq/rJIsKytIvUvmSShmX4ghBsY/TvG9dCgFiJDUQtQXvO0/IsY7z/Vhhz1a@nongnu.org
X-Gm-Message-State: AB4q+uHDo55kaw37GP1PUruOEeWO2Age0XGb4Ftp1T4WPtGoXHb+Z7iL
 OAQA+cCdI/oSJXpS7j15NJ7pYEs9biWNMAtf1QcxzySdOKNSZUIaAoLl/pBuSV9OW30sJlg1iDj
 wjvprWbDKVxB1+8lTIxPWFqSFVkpD5GAiIWACj2pm6qCsaWwr9+Y+hIyh5w==
X-Gm-Gg: AZFdTZfpNaJsPVQFDkl2e1/OpHDVF9ukUErba0RYV5FEbXK79U+JA/2hPHbEtJib6P5
 /69l3MMaib69bIaZgFzjXJMeGPucRrE4i+VOkus98ELhuvzefo5RrzlRq5G8IfFNz3qGsolyODC
 S0yZLig++W0GQcIqW77WYANAwxlbD6DoElS0deQqQLkc0QdE2ERrFQoANBe7968tk1/xJDz2Ab4
 NWE9Kw2d9F646pkf1o0KeH0iKgpVFCY0IGCIoWZQCj4oDsDGNmwGV2nRUsJYJG97B9GvUncYgy7
 xmaFeGOYqEtk2cBGAPf1NXgWeRmigiJVkvAUdW8u3EMkyOZmWH3x3xWscN+uKpeY47QeYdm7wBe
 vTrPJBVaPUZv3owNtmzVzJ6/xEJBeyeKPMuVj46C4c5R46wOxjpkPRnrjeAtnPp5seAbKWLBgwt
 YHsr5b3C0RjbY=
X-Received: by 2002:a05:7023:c9d9:20b0:1b7:7753:28a5 with SMTP id
 a92af1059eb24-1c14ee9ebc3mr7417298c88.7.1797879311829; 
 Mon, 21 Dec 2026 10:55:11 -0800 (PST)
X-Received: by 2002:a05:7023:c9d9:20b0:1b7:7753:28a5 with SMTP id
 a92af1059eb24-1c14ee9ebc3mr7417276c88.7.1797879311295; 
 Mon, 21 Dec 2026 10:55:11 -0800 (PST)
Received: from localhost ([84.67.163.104]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c49572fea9sm15637134c88.4.2026.12.21.10.55.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:55:11 -0800 (PST)
Date: Mon, 21 Dec 2026 10:55:00 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>
Subject: Re: [PATCH v3 24/31] tests/qtest: Add MPAM ACPI table test
Message-ID: <20261221105500.0000759c@oss.qualcomm.com>
In-Reply-To: <20261216072917.1129052-25-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-25-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX6wITSD8ODgR/
 /lzI+oHIJYZoVi9eQib6+BgwpNvtsFBheo9altOiBxh2VKzdWda2fDy26TiZNlQJu7SZxyeioM6
 YKj7uZtn8aEFWYITW0ARA9SEj5IGzNY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX8kpV3qL4P+Ta
 deaaaUi/W+QKdNt+B46Lfyb6YuUu4F6Wb5KB7yTcOilkxy3fgRKAVlfIm9hiFzvnD13A7wj+COo
 o9qAkVwBaPLxAHuU6AryL/jC2z13otvDhXOZ4uOJQw4a2rxqADf8Nmwwce9tfGwM4Jy5NgMhKmq
 4NCPhTlpEe6akdS3ZMuDaezIjlIgey6cwP9BhcFMsdxCSas8ZHVcTQ6qMwnTOdHkYhxkDAKyMAc
 XS9ckyJg5f/NJp6zseFkW3Ljj28DlJPlIuA3o6RPGESU9m6HI+E6OdYLldgmmgj4Pn4T4pYEIX8
 HLnesp5RvwpscMAhg9QUY8ASop94gZfrLLHko/JFHrToV3muGZxKrHRSgWPgYJ+C6kkiO6MXTnR
 RvmuQIGbZFoXhqB6gVsLbaK0U9fyBDY7X/S+IRDsrcjtV/w0/A+1Kmw74nYu2lTWdjMaXKg/qH6
 Q+6TaomKAD0gBdvcOtw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b297610 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=dUrjJ/DJsSuunfmKqw4J+A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=geCKoaTOPBd-ktEqTicA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: b8KT4BspUhIhI_o28BzVkhTYT-_MZ6jh
X-Proofpoint-GUID: b8KT4BspUhIhI_o28BzVkhTYT-_MZ6jh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:29:10 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Add an aarch64 virt machine case with mpam=on to bios-tables-test.
> The MPAM table covers the memory-side MSC and the L2/L3 cache MSCs
> using the default MPAM cache topology.
> 
> Use -cpu max, as the MPAM default cache topology requires an L3 at
> socket level, which the cortex-a57 CPU model does not provide.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

