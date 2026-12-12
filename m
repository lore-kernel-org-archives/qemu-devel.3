Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD24606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 17:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xfd7LKql;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RbMNkvyP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcQwB-0000Kx-6m; Sat, 12 Dec 2026 12:31:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQw9-0000KE-9k
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 12:31:09 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQw7-0003d1-P0
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 12:31:08 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58bpZ190745
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 17:31:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=PGQ+YNtIvsU9ydj3SvF3Z6
 0P5QP8omgX3f2ORnoVOGQ=; b=Xfd7LKqleJJ4BWrCzs8IhrjP0dMawuRxecc0Hc
 oTE2Me11dbZEGxUmTAqI567ygVlFKHj5HIeAghpLXzWZ83XWDJzQC9lh+nTNZZux
 JsWrZO2o4z7aDRn1COo1RzeBYyWbJar8Dd7AbaO1L/vvlM+SDm4SGUNnyJfIAxt2
 60TTf7FBuCd1O6k9Pl8U7MceP3MtiLX74BesJSlG3//7N1ncFP6EaENB/2F9hqJQ
 ZznOuoYx8Vq7cUT2m7FD1A2HISR6I5naGDAkanUQLn7fiig0sHkzftyTBdH32B/d
 VGyrlBfe6/aP4yr9gnDrows02/RxZRoRgFKFHzr5k7WH5bxg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrh5m5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 17:31:06 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55eae7c48b3so5637921cf.3
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 09:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797096664; x=1797701464; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PGQ+YNtIvsU9ydj3SvF3Z60P5QP8omgX3f2ORnoVOGQ=;
 b=RbMNkvyP6TNn/7h+iH7xrFLXGt7Yaipxvwsil2g66pp42MSnVI+tc6jwx6kCckmUW+
 qQ1/PMrE+0PXxZWoFAN5UAe+l8dIxyGpqFXhafSX5waVaaPx1N+9gKcl6XeQBhM3ajGT
 Ttv6NQ35cblRIM7SUNkGkjRYPYfbhLlux6hSOBRVatK2FYB0QErmoHGeMKHin9m8eUSw
 ujTiPmVPGCrSMAKiaug1i4Xu8uvIL+gz7tGRptfa70yw5wKagrcqjs2D3KEm+C6uZy7o
 DsNZzTCOcioqbXt1Np8VHN/XBnjI7W+R2jaAbnaW90GMi04GgGk6YXBtiEFS3Am8trX8
 qVjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797096664; x=1797701464;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PGQ+YNtIvsU9ydj3SvF3Z60P5QP8omgX3f2ORnoVOGQ=;
 b=2HUzSKOHWpc/SV8IgUTD7pZJfbeyLKBLF8/VcqT3shqCiacnGPcsfzIqIYq8dvEf2T
 dEdQdZu99pHlecWV7558Tb/w3e2MXONrKbrOIge03hG/iyXjgj+l6wYkV7xpPazwFy7y
 5NoOYONyDEo/VMoLS2nj/9/WOE0hTztktK4slopSL/hd1iOYsACOG6wMf3j5QXJENMhg
 eV4MpvI7b9raL0UpiSR4Aof3FV7XlN2wcLTSYGdNwdQqgSBc7w2v7TUBuPOvfpJ1CBEt
 xr9SoT4kLRLRXZG6V2ekRpsBofj0VQpyNp4Vx55VWLSaaRuhWvC9vPLc9a87XFxGzlAc
 FRcw==
X-Gm-Message-State: APuU4Z9pmlQ8CGTj3x/7MQEZtlmcu6wQDX0XJgtTpn6mPcLSNcf3QuEx
 a/+3vMzl2eaBlBqj9UgCmTQHnqGVNvhLMahUpF6IHH4Wk0jldHtgxbTG5Cz5/Qos9A7FUbQlTg2
 qHGTvxFMbP5HNuwmFqcF1uvMgj53lQte105LkeJecFgNGmnLi3SpViiFzVIjzOMyqQA==
X-Gm-Gg: AZFdTZfYp42yTC8TT4WDRWAJ3mt88gY3Q223zeSKnTkP5ufk3TPVtNZVEHM35NvEcMI
 5GOJnQuL8OplptEsRdg1m/gEH+O7wIpfu8bdpZlRLr1NM10U0Ch/9F4xmPfNGevw3QMpNMp4u9f
 ifIRu7YUagAwH2JWIDnv2HVb9m/ZUt3Xt1xSTXilXLrg080geXQFU1LGRAiB9v/ZyL1+E+qx9TV
 VyuFkaZjJxOZ/iOX+iHRVO2eoHAB0p3X8/Wb2xybUoGcOxD8auJTmLytYrGOrar0Oo1YXUdpEb+
 +wmaDEcXgJbYhpEV2t1E1EDOq5gp+35n92MFkBsPC9T79guad8qss0r4MBcCSPeX8bCOwPej0EU
 pfQ4uUT3fX36CmoHYEgIklhk2gtzI9/eVlYuU4Z2qaTzM3f1FH5WG/XU84MsZvmjAvt5/wzoefG
 qcH4UEXDYB9Z8dOeBo23QgURhZ
X-Received: by 2002:ac8:5f13:0:b0:536:352d:65f6 with SMTP id
 d75a77b69052e-55eab5defebmr25942351cf.64.1797096664253; 
 Sat, 12 Dec 2026 09:31:04 -0800 (PST)
X-Received: by 2002:ac8:5f13:0:b0:536:352d:65f6 with SMTP id
 d75a77b69052e-55eab5defebmr25941921cf.64.1797096663716; 
 Sat, 12 Dec 2026 09:31:03 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cae4sm16207658f8f.36.2026.12.12.09.31.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 12 Dec 2026 09:31:02 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, qemu-arm@nongnu.org,
 Subbaraya Sundeep <sundeep.lkml@gmail.com>,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 0/3] target/arm: Test emcraft-sf2 UART and have stable QOM
 paths
Date: Sat, 12 Dec 2026 18:30:57 +0100
Message-ID: <20261212173101.92523-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX8YIEDOtBfGpv
 kLAywxftMEZjPxGIWazDMUmIP+WsTOq3VJx4lM1Zke++CEvcdmzhB6yAh3Zs4vvjLENKxSFHizx
 mOET3vGscXyof1xtA5b9t4ATqs1yatWEjVrsEzBz8vsEqHK9LIePCZh3GQE6YxYogaqLppzWbGu
 Cg2G4uC+tTj1wP1S5hoyVp67ertsrKOry0n4pQ/UCsfkdhE/yMbRGVgEoy3AQo66WIoQw/pqKVQ
 MHidZz7O9TpBTJsYRM2GKpEWNpMm0vPk/98WKejK3A9FPc5SI7YW0NJ9D2tJwyZdiJL1f0vgMv/
 1wp6nZqXet2DWvaqKFXa/Rsc6qeTXSiRYVdl33MPbQc0To1CCRUJivCkkWLTxsiFDi526FmDWVV
 OIl8uQ/FDpWkqAekL3iwq9PUkxa/rG5SytHzuRx5URS52/8gpwx4/N1bWytr4UMxGKDGdCCRSqd
 +f3oUhIbvRC05SzrLSA==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1d84da cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=-QzT-rketRjhKyCdm4IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: fDsNuK31S3IDCr1MmiHxeGRj74_huhpp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX0/vCyRXTrkxr
 JYbek3as7xxdQYDEokZkT+DdPdJO5JhsNPDWeUu35d5eVSXxO6lzwiQlZvdwd7SESBcOV4KpAkf
 SDe+nye5ux5iJ3d8Q4vkkM9hNCLYItw=
X-Proofpoint-ORIG-GUID: fDsNuK31S3IDCr1MmiHxeGRj74_huhpp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120069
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since v1:
- split 2nd patch in 2 (2 distinct logical changes)

Add a trivial UART qtest in boot-serial-test.c,
assign QOM parent to orphan devices (switching
to newer create_unimplemented_devices API).

Philippe Mathieu-Daudé (3):
  tests/qtest/boot-serial-test: Add the emcraft-sf2 machine
  hw/arm/msf2: Convert to create_unimplemented_devices()
  hw/arm/msf2: Give the UARTs and the SPI flash a QOM parent

 hw/arm/msf2-soc.c              | 33 ++++++++++++++++++++-------------
 hw/arm/msf2-som.c              |  1 +
 tests/qtest/boot-serial-test.c | 12 ++++++++++++
 3 files changed, 33 insertions(+), 13 deletions(-)

-- 
2.55.0


