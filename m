Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665BE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J05zne3d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OHkn8Ykh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVhJ-0005p3-UT; Tue, 01 Dec 2026 16:47:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVhC-0005mo-5o
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:32 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYVhA-0006Gy-1q
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:47:29 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1JfR4j079560
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 21:47:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 i81PQGRuRybl0SbNUArKkrl02X268CwyLdWGUxntDGM=; b=J05zne3d4pwOpi73
 U0EKpWPwvHOqZgEINroaW0ftoI//+xljCI++W2CnIF5RcFDpUn3btthvjB1HQ7qI
 MR59+LQguNRmbxrpL2w83x4p/4hv6PXxXPh1Pzt1uek8uPVVaLD1pz9SFzFJ4fuE
 eqel/9TLKzFZs906gSDmklHNQ0vUD8w4OoV6nnhOZyR4mJjHlwc5XwBK2bWSO83Q
 Tln1wEhWh9J+A69wYVuAYYDM1FJfvzZpStd/wvCZG7PoRT05frT2TOdS8Ueli3IK
 /xc/RIcaXm29l0B9YuqWY0qxKSDki+hcfDVIU9pBAwL/rMDrSRv22CnC3ia61Xao
 YOYl9Q==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m88cjq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 21:47:27 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id
 a92af1059eb24-139b62317d0so17260463c88.0
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 13:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796161646; x=1796766446; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i81PQGRuRybl0SbNUArKkrl02X268CwyLdWGUxntDGM=;
 b=OHkn8YkhG/S2wt7ms872ceBw0CiOY/92ZCejqrJnKFzXaXpLT2l50QtjrBagoQKdhK
 RYZOvvWm/dSC/oa5xhrPn0JCZfwzDm6ffbLeG8n1r8kdEiz6zgqn5O9WcrbFNKPpz5hO
 bohCxXfrbhRQSqPNqbQwLA5SZ9waMeqnS0NmxR2mO7AnFNz6S0HJYupodL1wWG3eyT0V
 qwyNw4K3JvQ7OA9XhebeQwJybHqpzFGslnv9Hsr69GBwmW8NYSCRVUtHX2AoBHSV0CNp
 DhdUKIli1TLphcDK8zgdPe3jYMHU67wYOESWvMfZHMywt94Li88QZGaEkmbI16qQ9XHL
 0Jpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161646; x=1796766446;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i81PQGRuRybl0SbNUArKkrl02X268CwyLdWGUxntDGM=;
 b=ItONdP3EnUbyba9Vl8Nv2WiWukEuNv1qlRitBh+M29GCHnzL6Grdj5C5lxfRFFzYng
 Xj6bwE34QuPzTdugCBquWKI5C/R8Hf2d92DsR8fpqMcmZFPboetIQD18yshOAx0e1cOd
 2T6LSjpxsJPdv6DFVZ57b1QNQy8AZIpseCmG3BtVKQRq7ZrgWjORkYUhhsKiqXaENLK+
 3DWtQjFEzJGg0spPz+Jqv0MeNXpl2YJDq44r0OH/rX9LBiqVCBtfpt7z6+13DbOymRZl
 gC+yKhGjaGYMWpHBq1nTwAJCqCRnejIgL55m2X77hwa/r+KCGHpW89B4WX7EIfIgrUHL
 Lsow==
X-Gm-Message-State: APuU4Z/v0HZ+JTj3fYuAmsnvcaQ2vWjKLkd8jY1rHc2fnjjUbd8Ju//d
 Z0zjgRVwAMpy1SPG+aEfxSJAXO0L5ESmfNbdp/JKsXk2OTxMDb6RS2TSwOksHJmj/b0uFXBaJZK
 +y2N/izyfgmveEdCB9EWs6/+/pUC73wt9c49BwjZFGPDeFA+3lI61JRLTWqov3QPzBg==
X-Gm-Gg: AZFdTZesqBZDQ5XOooxXdt055NxJw35ALcAB6LqVgD2R8e7D7nqlef2JF2m7tNB/PJy
 9GNHHKwKR630U9l66i3w9cxeT7ikjFEIucFIhUoXDdOWSDDunvjiuPuqVNiP76V6G9+Fvnrrtnx
 gcLeZkMEP2yPUUdBiu4DpqPJ/IbU2jq6f4RmuidsYL8IvVsJjh4gM4CeZjBD6bc05UacxuKiCeP
 ciHfXiAmV++9NZL0fr63CJ3fmvf8sHRMVDCzoTCQiEkGXKNuQDitgiDAmAcrbz2ovFjBNrnch0q
 U0scVgfXPTc859cE8AjMba0xnwST367I/PUnY+2uUXFakUjgQDTQR/Z/IO4GEYko1Yg4uvYcjOm
 JVzLQcKAWPK6qQHsLRsIVKEnS2tyTN1taRx0+7xgx1MU9X2cOFBSPvTk9j/y8RVoGsERhI7iJgA
 QntonXk47+5kRe+h9wGx97
X-Received: by 2002:a05:701b:21cd:b0:1b5:e9d:c641 with SMTP id
 a92af1059eb24-1b5568bc08amr36955809c88.18.1796161645758; 
 Tue, 01 Dec 2026 13:47:25 -0800 (PST)
X-Received: by 2002:a05:701b:21cd:b0:1b5:e9d:c641 with SMTP id
 a92af1059eb24-1b5568bc08amr36955785c88.18.1796161645178; 
 Tue, 01 Dec 2026 13:47:25 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm137781832c88.14.2026.12.01.13.47.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:47:23 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0 5/6] tests/functional: boot Linux on qcs6490-cdsp
 under minivm
Date: Tue,  1 Dec 2026 13:47:14 -0800
Message-Id: <20261201214715.3042464-6-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
References: <20261201214715.3042464-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX0RWA3zvZnf6k
 186tT20holzXhYmk2M/iJ8WFRZ4KLqT3AkAKorPy9lMFf5kQDxOpjz+2wWqghRZF3eIuIzu3LAR
 jnqSzsHsklZAgVbTVH3/91MM2r+h+VQ=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f406f cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8 a=ML3RVwz-kh_Y22nDnZcA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: DjZldb9MoRZJvhs4hLlKc-z-zufGYYgX
X-Proofpoint-GUID: DjZldb9MoRZJvhs4hLlKc-z-zufGYYgX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX/069RnPRBHaj
 20yW1WzQVAnab6xQPhy4vY/50yk2Y5ltbEle4jvbRUqhOvrgzDAD4t9PvrN+Ue/47h5lp/dN0lW
 d/py4j/fyXDQvsSDOctGTdP7YfirBq0YG3TYDiONww9nClW6lJuHlEXoHGLs78R601pcYEonun1
 siGoWH6LmGfTbrhr73nnXKTc1A0OoONvv3+Akcp7z1a201P4QCcRKNRdkh0pS4swngy77jNPdFp
 9eLPwdFjGXH0jReAnN/7UNyx4l+Rmox05uV5pwInQeRfi2+NtyBM3t3fh+qsxMNgU4RQmUh+xZP
 kgAsCgqnshAiCzKK6P3m6twQ4sbQwsW4riVYui16XVKIWH2kPUiXlIDc5uqUH5A5dDvbH4k3wtP
 vaqQKwzHVeQG9FJjq+ZE9Db9RL59PtrMQmh3semoKZ5ORDbo7GGNfBXANnkLn8h2UpcKHd9GTiM
 A+mCOLd/41YKl7GECkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010086
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qm9vdCB0aGUgSGV4YWdvbiBMaW51eCBrZXJuZWwgYW5kIGluaXRyYW1mcyBvbiBxY3M2NDkwLWNk
c3Agd2l0aAp0aGUgbWluaXZtIGZpcm13YXJlIGFzIC1iaW9zLgoKU2lnbmVkLW9mZi1ieTogQnJp
YW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRlc3RzL2Z1bmN0aW9u
YWwvaGV4YWdvbi9tZXNvbi5idWlsZCAgICAgICAgICB8ICAyICsKIHRlc3RzL2Z1bmN0aW9uYWwv
aGV4YWdvbi90ZXN0X21pbml2bV9saW51eC5weSB8IDU2ICsrKysrKysrKysrKysrKysrKysKIDIg
ZmlsZXMgY2hhbmdlZCwgNTggaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNzU1IHRlc3Rz
L2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X21pbml2bV9saW51eC5weQoKZGlmZiAtLWdpdCBhL3Rl
c3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi9tZXNvbi5idWlsZCBiL3Rlc3RzL2Z1bmN0aW9uYWwvaGV4
YWdvbi9tZXNvbi5idWlsZAppbmRleCAzZGQ0MGVkMDQ2My4uMTA5YmFkOGRhOTAgMTAwNjQ0Ci0t
LSBhL3Rlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi9tZXNvbi5idWlsZAorKysgYi90ZXN0cy9mdW5j
dGlvbmFsL2hleGFnb24vbWVzb24uYnVpbGQKQEAgLTYsNiArNiw3IEBAIHRlc3RzX2hleGFnb25f
c3lzdGVtX3Rob3JvdWdoID0gWwogICAnc3lzdGVzdHMnLAogICAnaGx4JywKICAgJ21pbml2bScs
CisgICdtaW5pdm1fbGludXgnLAogXQogCiB0ZXN0X2hleGFnb25fdGltZW91dHMgPSB7CkBAIC0x
Myw0ICsxNCw1IEBAIHRlc3RfaGV4YWdvbl90aW1lb3V0cyA9IHsKICAgJ3Fjb21fZHNwX2Zpcm13
YXJlJzogMjQwLAogICAnc3lzdGVzdHMnOiAxODAsCiAgICdobHgnOiAxODAsCisgICdtaW5pdm1f
bGludXgnOiAzNjAsCiB9CmRpZmYgLS1naXQgYS90ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVz
dF9taW5pdm1fbGludXgucHkgYi90ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9taW5pdm1f
bGludXgucHkKbmV3IGZpbGUgbW9kZSAxMDA3NTUKaW5kZXggMDAwMDAwMDAwMDAuLjMxOGYzOGE3
NWM4Ci0tLSAvZGV2L251bGwKKysrIGIvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3RfbWlu
aXZtX2xpbnV4LnB5CkBAIC0wLDAgKzEsNTYgQEAKKyMhL3Vzci9iaW4vZW52IHB5dGhvbjMKKyMK
KyMgQm9vdCBMaW51eCBvbiB0aGUgUUNTNjQ5MCBDRFNQIG1hY2hpbmUgd2l0aCBtaW5pdm0gYXMg
dGhlIGZpcm13YXJlCisjCisjIENvcHlyaWdodCAoYykgUXVhbGNvbW0gVGVjaG5vbG9naWVzLCBJ
bmMuIGFuZC9vciBpdHMgc3Vic2lkaWFyaWVzLgorIworIyBTUERYLUxpY2Vuc2UtSWRlbnRpZmll
cjogR1BMLTIuMC1vci1sYXRlcgorCitmcm9tIHFlbXVfdGVzdCBpbXBvcnQgTGludXhLZXJuZWxU
ZXN0LCBBc3NldAorZnJvbSBxZW11X3Rlc3QgaW1wb3J0IGV4ZWNfY29tbWFuZF9hbmRfd2FpdF9m
b3JfcGF0dGVybgorZnJvbSBxZW11X3Rlc3QgaW1wb3J0IHdhaXRfZm9yX2NvbnNvbGVfcGF0dGVy
bgorCisKK2NsYXNzIE1pbmlWTUxpbnV4VGVzdChMaW51eEtlcm5lbFRlc3QpOgorICAgIFJFUE8g
PSAnaHR0cHM6Ly9hcnRpZmFjdHMuY29kZWxpbmFyby5vcmcvYXJ0aWZhY3RvcnknIFwKKyAgICAg
ICAgICAgJy9jb2RlbGluYXJvLXRvb2xjaGFpbi1mb3ItaGV4YWdvbi8yMy4xLjInCisgICAgQVNT
RVRfS0VSTkVMID0gXAorICAgICAgICBBc3NldChmJ3tSRVBPfS9xY3M2NDkwLWNkc3Avdm1saW51
eCcsCisgICAgICAgICAgICAgICcxOTA4ZTljNjg0ZGY0ZWI0NGQ3MDBjNDA5NmUxYjJmNzNhZjY2
NTJhODc0ZTM3N2NkOGM2YWYwZjU3NjBkNjZhJykKKyAgICBBU1NFVF9JTklUUkQgPSBcCisgICAg
ICAgIEFzc2V0KGYne1JFUE99L3FjczY0OTAtY2RzcC9pbml0cmQnLAorICAgICAgICAgICAgICAn
MmI5NTg5NDViMzhkYjU0MTQ1MDUxZjc2Yjg4NmY0MmRkNWRlZTcwZGIzOTlmNjIyMmNjYzU0ODA4
ZDZiZGQ2YicpCisKKyAgICBkZWYgdGVzdF9xY3M2NDkwX2Nkc3BfbWluaXZtX2xpbnV4KHNlbGYp
OgorICAgICAgICBzZWxmLnNldF9tYWNoaW5lKCdxY3M2NDkwLWNkc3AnKQorCisgICAgICAgIGtl
cm5lbF9wYXRoID0gc2VsZi5BU1NFVF9LRVJORUwuZmV0Y2goKQorICAgICAgICBpbml0cmRfcGF0
aCA9IHNlbGYuQVNTRVRfSU5JVFJELmZldGNoKCkKKyAgICAgICAgc2VsZi52bS5zZXRfY29uc29s
ZSgpCisKKyAgICAgICAgIyBtaW5pdm0gdGFrZXMgdGhlIHBsYWNlIG9mIHRoZSBIMiBsb2FkbGlu
dXggZmlybXdhcmUgYW5kIGhhbmRzIHRoZQorICAgICAgICAjIG1hY2hpbmUncyBkZXZpY2UgdHJl
ZSBvbiB0byB0aGUga2VybmVsIGl0IGxvYWRzIGZyb20gLWtlcm5lbC4KKyAgICAgICAgc2VsZi52
bS5hZGRfYXJncygKKyAgICAgICAgICAgICctYmlvcycsICdoZXhhZ29uX21pbml2bV9xY3M2NDkw
X2Nkc3AnLAorICAgICAgICAgICAgJy1rZXJuZWwnLCBrZXJuZWxfcGF0aCwKKyAgICAgICAgICAg
ICctaW5pdHJkJywgaW5pdHJkX3BhdGgsCisgICAgICAgICAgICAnLWFwcGVuZCcsICdjb25zb2xl
PXR0eUFNQTAgbWVtPTI0ME0gbHBqPTg5MTI0MDgwIHJkaW5pdD0vaW5pdCcsCisgICAgICAgICkK
KyAgICAgICAgc2VsZi52bS5sYXVuY2goKQorCisgICAgICAgIHdhaXRfZm9yX2NvbnNvbGVfcGF0
dGVybihzZWxmLCAnUGxlYXNlIHByZXNzIEVudGVyIHRvIGFjdGl2YXRlIHRoaXMgJworICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgJ2NvbnNvbGUuJywgZmFpbHVyZV9tZXNzYWdlPSdL
ZXJuZWwgcGFuaWMnKQorICAgICAgICBleGVjX2NvbW1hbmRfYW5kX3dhaXRfZm9yX3BhdHRlcm4o
c2VsZiwgJycsICcjICcpCisKKyAgICAgICAgIyBBbGwgc2l4IGhhcmR3YXJlIHRocmVhZHMgYXJl
IExpbnV4IENQVXMKKyAgICAgICAgZXhlY19jb21tYW5kX2FuZF93YWl0X2Zvcl9wYXR0ZXJuKHNl
bGYsICducHJvYycsICc2JykKKyAgICAgICAgZXhlY19jb21tYW5kX2FuZF93YWl0X2Zvcl9wYXR0
ZXJuKHNlbGYsICd1bmFtZSAtbScsICdoZXhhZ29uJykKKworICAgICAgICBleGVjX2NvbW1hbmRf
YW5kX3dhaXRfZm9yX3BhdHRlcm4oc2VsZiwgJ3Bvd2Vyb2ZmJywKKyAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICdSZXF1ZXN0aW5nIHN5c3RlbSBwb3dlcm9mZicpCisg
ICAgICAgIHNlbGYudm0ud2FpdCgpCisgICAgICAgIHNlbGYuYXNzZXJ0RXF1YWwoc2VsZi52bS5l
eGl0Y29kZSgpLCAwKQorCisKK2lmIF9fbmFtZV9fID09ICdfX21haW5fXyc6CisgICAgTGludXhL
ZXJuZWxUZXN0Lm1haW4oKQotLSAKMi4zNC4xCgo=

