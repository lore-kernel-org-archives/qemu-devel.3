Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9F5606A32D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlMyvL1S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SRI/rc13
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb2aV-0000Uk-M7; Tue, 08 Dec 2026 16:19:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb2aT-0000UF-PO
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:19:01 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xb2aS-0008H9-1W
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:19:01 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B8Kl8RQ1263914
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 21:18:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=Uk0w67IEqRZokXklX20x3g
 kW2wsS5bdik0YyuT3Nbz8=; b=dlMyvL1S8XpbWc91jlOTFEoP1GUwLPl8XXz+zS
 jUkb32txHJNLhaKju10ClUXjJ2UHJ36XlL5Erg5yoTj5ZfyraNY8ptVUU80YbJjm
 66EuzleMdjBdM9Qx9ElIHVswx9mauRWj90+ICDmxR1eIy3qyokk8u/C6YIMOfotF
 5Q7kLsJ79oYTJfGCXWoSfNUPd4KqYy5uu25XiTXDloIJl8EO2nufqJzfv/M0FpZq
 6bQDxJ27fa/BurIki2hmr0wU08oHyALiFM+TMPiligU3cI5OmPw5/0T9bQ/iVvvy
 c642vFXFxS8MGto8Q6jK0U36M37RkNO0T162LUSuwMmNVmZg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jekav9uww-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 21:18:58 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7db179783f3so147005137.1
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 13:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796764738; x=1797369538; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Uk0w67IEqRZokXklX20x3gkW2wsS5bdik0YyuT3Nbz8=;
 b=SRI/rc13aQnSUoGXOxW/7/JusDLnUlPhUdq0X4BTQ3a6sns7LPHprUIQhlE8DymD63
 0fBCLwNIYHhNXdU6Bh3htztTGe31ei75AgdtPDnOvRqxQI3MNdlUPRsllemjExofbABw
 tvRSdgYYe50MGljtkfvv5JubXSfMz+Phl20AovcUuQBjXpa6giVdudRhykyznf9Vl/KQ
 dryX1mPJZq8QLKzIg24hjG1GLwSKWgIgu3Wjjzp9f84KbddY+RlVeVIQUbOC7vp+OAIu
 L+fyMDld78TRIQXviavurfrJdZXNt615SvkR+0LuBndjhH6rjnf0BTJ59qJgm8BHpaTG
 AIrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764738; x=1797369538;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Uk0w67IEqRZokXklX20x3gkW2wsS5bdik0YyuT3Nbz8=;
 b=XekaQd4RVdbR8SOYVMFsF53x2EqtTUuDeazOG2aKXwsoq+kmhugQVfz1IrpfecD1g5
 Rsax5NIusjhBE6CnhZItKkLDz+u9GyxHyivNJIGOjLm888tYpIzvmAz1J6SQGp1hhtr5
 47CIzCyqlCot6lOFbVjP44ZbTcxPFlHUeKdtMFXNDOcIrN2TOpvWRF6HxtYGYwHQ6k3A
 leRBreohubGzvFN2gg6Qmb7uNDeMlZrtVvxqDr31HOtKO8CyXiMghPyUzB0cVCh2OyW3
 Pnyob4hZPvA8JANqN4Iugiq/NqJ03eNDQFuXltgjCi93IupTQq+X/2+tOD4SmdhMJBAm
 YtbQ==
X-Gm-Message-State: AB4q+uGnDHq1RJ/K6Kn/CqQbk+E6mAbKopK+1MwIh24pgmXl7UkVQK6R
 VI7p71J6mjqRfVLUzb/6DW/oS+dZ5vxY6BJkDMV9T6RbJcqQ4ylGJEE0moQTJWcaO5Hftm2JzGA
 l7DzZft90QyglXCbFzTi6SGAyJeWlGJ/18vaIgo44tb7fPPRFT3i3SxA53bp45i0ipxE9
X-Gm-Gg: AZFdTZcy4VU3CMqfrbEvMNQnjS+p/Xxew5cFaaUaO1mIhdKhMaAre9axYpqt6SRcjlz
 DT6m/DFbAeIPJjUdvqK+69hI/zCsSQW2Z9FdAlx/kiZ4QvQQoOiQGkp8mYTzdHsusVjp9Gk9ejr
 OguUlRknaFb4kkVLeX82/hMWLfm6SRnkQH6XscU0iV1C8SHsR1XO2W27Ogv7S4IdwYPn47DyfwR
 8MH+CuKQVrQ/saHuuo8XvXcnmgWQP6EaWKWvbj81DgHI6C5T0l7etL6zo1F5G5snUXTl6vjcjw6
 0xLZRyMkkptMygQ9RC1SxDHYmfte2cj1C5Xns0v2bbbo9VO8GcXzmJ8ZtH8maAL4ukhvj9G3/T+
 QROI8w8hftjtU7vVlgT4NSowhhl73ppIoRDc+H12bcIRs9scirGAuosjd+gvKXCUGY8iG8X/dqr
 VwK6+fKA5NewodgQ==
X-Received: by 2002:a05:6102:2ac4:b0:7db:56a:eb0e with SMTP id
 ada2fe7eead31-7db48fc5c83mr350271137.33.1796764737732; 
 Tue, 08 Dec 2026 13:18:57 -0800 (PST)
X-Received: by 2002:a05:6102:2ac4:b0:7db:56a:eb0e with SMTP id
 ada2fe7eead31-7db48fc5c83mr350266137.33.1796764737136; 
 Tue, 08 Dec 2026 13:18:57 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be58f7sm1489105f8f.12.2026.12.08.13.18.56
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 08 Dec 2026 13:18:56 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Subject: [PULL v2 00/10] Misc HW patches for 2026-12-08
Date: Tue,  8 Dec 2026 22:18:54 +0100
Message-ID: <20261208211855.95377-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3NyBTYWx0ZWRfX7LdPNP5C4Zhy
 bLNQVzp+ff/9iTeGOqgmhy8GGcfRfP7DYG0XBxrlhzCEP6hCqyzU/KHQM9nBW2ptQ53UN/joIkn
 dm9PYcXQhviofN4G2Ox3SPxovoXc/4kDcXcf6njaexbeJQvlr3/p1/MLwXf92TD/BjSGVulCiHH
 LPsS+vX+JAnQXViq7eqPHfBhze05uTpAOxzNsgODXivjc0Op96YbbADk+8xXYTjg5hXGhILt9H4
 knDvhC948S7UQ9NFDFLC7/h+gEi5eeI4iRJujAY2IKQY4M3eZiGy0CixuRaGrFiDwzeIc+el2xG
 P8f6QTdzyrTBlByMfenznBy1fvIpPNDZu7C16p0J4bFJDJUoa8OfI0Vm0JuzaJoZPY8U5XAfrYo
 ZF5QgZXv7N0b2RQj/Bx3oCekthBkmKGOOxhRYu7ZVbZ7+QsmZaXJvzyIJBwbRHCKaTS7W+UBY2z
 aAL+rfUK2Tt24vVxoXQ==
X-Authority-Analysis: v=2.4 cv=YIMKWhGx c=1 sm=1 tr=0 ts=6b187442 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=p0WdMEafAAAA:8 a=NEAV23lmAAAA:8 a=szaLvrJQSLmIPtfmTvUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: S_-2zFfcoE11tl4LX1g1zhLS1wRnucYV
X-Proofpoint-ORIG-GUID: S_-2zFfcoE11tl4LX1g1zhLS1wRnucYV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3NyBTYWx0ZWRfX2TtXmDh7enuV
 1cTc5NvXN0iv/2YzPbfn+zJdlkgoipX3XGHZuKpudukvSI40ztRyt0zJf85jSfGoCeoIKHBJCIN
 aJWrZXuJSLN3r0mieGW/WGX12j4iHbA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 suspectscore=0
 bulkscore=0 adultscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080077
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2: usb-host: reset device state before updating endpoints

The following changes since commit 7223ad1c9ba358d5ead37c5b536061dfe2b3257c:

  Merge tag 'pull-ppc-for-11.2-rc4-20261208' of https://gitlab.com/harshpb/qemu into staging (2026-12-08 07:28:48 -0800)

are available in the Git repository at:

  https://github.com/philmd/qemu.git tags/hw-misc-20261208

for you to fetch changes up to fb0331402b13d07b877ffa0585fbd093913bd7dc:

  usb-host: Reset device state before updating endpoints (2026-12-08 22:15:58 +0100)

----------------------------------------------------------------
Misc fixes for 11.2
----------------------------------------------------------------

Andrew Nguyen (1):
  hw/net: at least one TX queue and RX queue

Chaitanya Dhere (1):
  hw/misc/i2c-echo: Fix quick smbus transfer

Connor Kite (1):
  hw/virtio/vhost-shadow-virtqueue: clear ndescs after use

Dongwon Kim (1):
  usb-host: Reset device state before updating endpoints

Manos Pitsidianakis (1):
  virtio-console: skip NUL terminator in port name

Marc-André Lureau (1):
  target/i386: report hyper-v crash info for KVM guests

Nayeon Kim (1):
  hw/ufs: Complete rejected query requests with OCS SUCCESS

Peter Maydell (1):
  net: Don't assert when net_socket_send() hits EWOULDBLOCK

Philippe Mathieu-Daudé (1):
  net: Handle QIO_CHANNEL_ERR_BLOCK in net_stream_data_send()

Shubham Antil (1):
  hw/usb: reject a transfer whose direction contradicts its endpoint

 hw/char/virtio-serial-bus.c                   |  3 +-
 hw/misc/i2c-echo.c                            | 10 +++++--
 hw/net/vmxnet3.c                              | 29 +++++++++++++------
 hw/ufs/ufs.c                                  |  3 --
 hw/usb/core.c                                 | 15 ++++++++++
 hw/usb/host-libusb.c                          | 18 ++++++++----
 hw/virtio/vhost-shadow-virtqueue.c            |  4 ++-
 net/socket.c                                  |  4 ++-
 net/stream_data.c                             |  8 ++---
 target/i386/cpu-system.c                      |  4 +--
 tests/qtest/ufs-test.c                        | 26 ++++++++---------
 .../arm/test_aspeed_ast2600_buildroot.py      |  6 ++++
 12 files changed, 86 insertions(+), 44 deletions(-)

-- 
2.55.0


