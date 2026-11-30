Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6864E606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EFiohDob;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rt6CzVB4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY9K5-000820-TJ; Mon, 30 Nov 2026 16:54:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9K4-00081n-4u
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY9K2-0000fv-Di
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 16:54:07 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKRCc51194518
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=PAyeZ+7/R+UHbQuef0xY61
 dCbKkBK/nX1oepC/o2rOU=; b=EFiohDobM+07NtD+j/OQRzl01+SsJSj4ftt3nQ
 ExkMiOORFJ/UbCLRJ0b37Vliv2/K0OprWETZbew/92dQjJzaZohadJy2WsX8+RMc
 LRtDtg74oPuiZ45NGeEF2zYYbb6FANZXg5nJRz57vRWLsHXG2B4FhZl+g0GyQGbG
 72frKINBOckpxhep/wE21bLEh44CwPdNbxtCpCtvCB+NkEpstlG9U/GgFxX9otqW
 1PDqThM/Hx0nYKMowtEL2D1fkTPTQ9MPSFxh6iEnVygHrdNdti4PR/uiZqdf3C3u
 WLussS71eBWzxY7+PLZQvzxa9QQ3EWJEkLlRq2M/W0pstdYw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphs8ek-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 21:54:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495a1f5e47so156614785a.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 13:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796075643; x=1796680443; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PAyeZ+7/R+UHbQuef0xY61dCbKkBK/nX1oepC/o2rOU=;
 b=Rt6CzVB4Pw8aVTTQCqzPeHd7eCnOU/1Y4h+y97DwX4zhJnm+a5trcC3qMiUF1oPyzz
 yIWVgm5B/O6SQMd7HtUMQiTgKju6Ac3DVwW+eSfz5zgFr/SZqdCPUuOrrQyvVgTJJ8Kt
 LWy74wlSSYi9qdJwwjD80cS6Nsw4RW+zWLwTXFDcFjp+38tyssnRFEhZ/YQMDNha87H2
 BMl2Umt/J6vo1uPQ4HoW/kCsZ0QYNwFkckHF6mKXVAkr6BWSY6f2Qqpe6BAVP8yykQsm
 YJpVmlTHEIrKxlsWxzvJ5fiZLz7wR9nXTOUmaCgi66iUtNkkw7F8uNecQU6GM4+JhxS+
 ngbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075643; x=1796680443;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PAyeZ+7/R+UHbQuef0xY61dCbKkBK/nX1oepC/o2rOU=;
 b=ZPg6gIfmfrHqPQgkaUeLrTaCN6a/P5wuzmYjdjW6zOPxSeNGw0rt2iusHFEp491tsF
 z7ns6kXn09xNECDnh5ahrPPuy9xx5g6CL/RpDtw+iV6meyeSkdO4ryTjSA4fuknijYbM
 RQItEIPuStLkmq3sX+l62X9A+fb57fDt3fKaRhkCeC53/kTiJfiS7yyAxtGn11ShEFSw
 upFVZIs17EVpKHTt+fJ9ibGhasyuxE1UskTyyByASoXH3ODerLx4PL8WgnoCLmHUuI1u
 alzOnb8dcOQzVNy0mH2LtTCyqCqQX1M08dSW+kqU0QzCuHcRJJejYhTjG0XPw20dpwdV
 wEow==
X-Gm-Message-State: APuU4Z/mWcBRMUVB3dyQe5lbUeCs3oyzJY0pBV3r/TcpbPrbhcR2ATIo
 S2ozt0pAeq3S770dnm7tW521cgomkEKcs0SAJDhCE5PvTVBxtTOF5MdizG3akLuBqCCycD2pNMj
 RM+V4wsOwFELMOkBA9e3zsJdpIb73P++o5LS2lP6ZO/beLandwTWVBe3r88frJ1teOg==
X-Gm-Gg: AZFdTZehYGL85I3CIariDkcAc2HZf8p7d44WfzUWXmI4OvmnFL6D4QMAVfnIWAnSmVh
 6/3dmqhJULSG7wnuZF75iK1wxNJsqK0sQfHjNjXmQKKzgn0BFMQURZD0DiTP/0nnStkG8CoDKbB
 u81nBk8e21MXrPxCgrqCNkq8C9uobkE35OtoDXPYJdX7PALw4h+vOmrn0iimxuXYF2kytWxx6kb
 hxnojYrQ0FMwp8pg+bCP/eHNYVdD1pXIkjWbI9DkX2+/0o1c4MjcSzB6BdCfeS44bKVZ6oL9g3p
 nPf12Swh7ilksoJc92wHEGAG2aIRG8d1eWS9pgD7EIlxBF1KM0C0D/uocoSqXLphnHzkWD5VLQD
 lox2yhged5WGJp8EULzZufnyUDM/12Kmq1y1+loe4bsvhuDqCE1TGXSgYkyF7lS311LLgT8EnUK
 rh7Z2DDYiLorR9GuyhFcJ6Edf/rWI2DOFPlzA/pMgv
X-Received: by 2002:a05:620a:6602:b0:949:74d8:4706 with SMTP id
 af79cd13be357-949bab2a981mr6320806285a.72.1796075643423; 
 Mon, 30 Nov 2026 13:54:03 -0800 (PST)
X-Received: by 2002:a05:620a:6602:b0:949:74d8:4706 with SMTP id
 af79cd13be357-949bab2a981mr6320802785a.72.1796075642851; 
 Mon, 30 Nov 2026 13:54:02 -0800 (PST)
Received: from localhost.localdomain (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88442995sm1015853425e9.2.2026.11.30.13.54.01
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 30 Nov 2026 13:54:02 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL 00/11] Misc HW patches for 2026-11-30
Date: Mon, 30 Nov 2026 22:53:49 +0100
Message-ID: <20261130215401.90201-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0df07c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=p0WdMEafAAAA:8 a=NEAV23lmAAAA:8 a=3VsfhOXJpxNtnsVVi5kA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: VnDA4jIi5DoiFbCVK6a_YlRPV1eirxa2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX6u6b6RRuhEPe
 irdqlJHZ4vEEnjXuAF86DxUZLT30Xab9UrPhPaMfAXFXexhGf7JCtin2RvXxvPr9YCjbmHSS2im
 UyF9i6iwmrv6HdxN9k72oNC37ZOTMUw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OCBTYWx0ZWRfX7+bwB+w/odTz
 TIssyDhDQUaCvJpKVZVnHXaSMbTWO3XOmANv3FfPAGJkcz0dj10w3vWTz8VoLnBbWh2p0+Jq/XJ
 LyYle/k2gZmeeW/D+hAhlS98tEjsm2Vetgma0UpjbcdYYk3HXkLeoHtfGzGqyeF62EHsznPgsNZ
 0ne7QOOBXDKVIGkXN8H/Mbl9HeiTtOvb9jCP9huxb+qvFJ4h9Tta/P/pdrortXShtUUft62rOse
 kWB2718gLoKMNazz8VLS48fKJ7U8A2kSG1vQiVDvICb4+bhOPwAV6/8mAPBMazETvkKBPpAMyeh
 JRoPh0LUCpG4ODTgpBK2V/D4+poZi2+vzfk4Yp3JA6yeE5iBExJvbif9tMpABhHuCBij+v5uvxE
 gZkb4m2c7dPEp+bzlfYzO6oq7OkoUzA2jftIAhpnNAV0a1nxVeSM5+G6SOoNcaZp5hE7zkrevFN
 iwVWPOrxJx0Ugx/xRgA==
X-Proofpoint-ORIG-GUID: VnDA4jIi5DoiFbCVK6a_YlRPV1eirxa2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300088
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:

  Merge tag 'pbouvier/pr/fixes_11.2-20261127' of https://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)

are available in the Git repository at:

  https://github.com/philmd/qemu.git tags/hw-misc-20261130

for you to fetch changes up to d639f909a00ef9ca1fd367854149158e46fdad22:

  hw/net/can/ctucan: send a Ready TXT buffer that has priority 0 (2026-11-30 22:42:44 +0100)

----------------------------------------------------------------
Misc HW patch queue

- Fixes (SD card, SDHCI, SJA1000 CAN, Macintosh VIA)
- Use-after-free in some migration post_load hooks
- Remove compatibility properties for legacy 4.1 machines
----------------------------------------------------------------

Haseeb Ashraf (1):
  hw/net/can/sja1000: fix receive FIFO corruption

Peter Maydell (3):
  hw/misc/mac_via: register VM change state handler once
  hw/nvram/spapr_nvram: register VM change state handler once
  hw/block/pflash_cfi02: register VM change state handler once

Philippe Mathieu-Daudé (4):
  hw/sd/sdcard: Fix incoming migration of SPI mode cards
  hw/sd/sdhci: Cancel queued DMA progression on DAT reset
  hw/sd/sdhci: Treat Software Reset bits as independent pulses
  hw/sd/sdhci: Gate Auto CMD12 error status on its enable

Thomas Huth (2):
  hw/i386: Remove the code of the obsolete pc-q35-4.1 and pc-i440fx-4.1
    machines
  hw/virtio: Remove hw_compat_4_1[] array and "x-pcie-flr-init" from
    virtio-pci

Yashaswin Sharma Puranik (1):
  hw/net/can/ctucan: send a Ready TXT buffer that has priority 0

 include/hw/core/boards.h       |  3 ---
 include/hw/i386/pc.h           |  3 ---
 include/hw/virtio/virtio-pci.h |  4 ----
 hw/block/pflash_cfi02.c        |  2 +-
 hw/core/machine.c              |  5 -----
 hw/i386/pc.c                   |  3 ---
 hw/i386/pc_piix.c              |  9 --------
 hw/i386/pc_q35.c               |  9 --------
 hw/misc/mac_via.c              |  2 +-
 hw/net/can/can_sja1000.c       | 12 ++++++++--
 hw/net/can/ctucan_core.c       |  2 +-
 hw/nvram/spapr_nvram.c         |  2 +-
 hw/sd/sd.c                     |  5 ++++-
 hw/sd/sdhci.c                  | 40 ++++++++++++++++++----------------
 hw/virtio/virtio-pci.c         | 13 +++--------
 15 files changed, 42 insertions(+), 72 deletions(-)

-- 
2.55.0


