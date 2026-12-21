Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5729606A330
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=OTBYMUq2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfj2B-0002Dj-I6; Mon, 21 Dec 2026 14:26:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xfj20-0002D1-N3
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:26:48 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1xfj1x-0000v7-W7
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 14:26:48 -0500
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFUIlF2024099; Mon, 21 Dec 2026 19:26:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=3IgQN+
 hiEvW35DfH9KTY2qL7LvsQEp9koeycoqQOlWg=; b=OTBYMUq2p5jtgVb1V8Bpbr
 ObG3+QArqAFiG///ogrd71ac3tRYGMAhNJZBzjpFeTIEKHzj6xbst47cGy1sLtJZ
 s33SeHQXqzZZuf8FjLzAX+U6Dg3oWoOVjFDWUtJyq+inlYwOk2TVAUYfA2BEQN5n
 juHZTlQMPpLJyFv1QlMQNFBU7cpVorcpl9kLVbjlSwAXh7yctojjAqkyKLKEK6bG
 ntt8gYJaBZra29cgB6MRLexf7BkU4dC4AFmEpEEAf7E4ACZb1yTl5u9Ds0WdjdHu
 lG1ptF6psDw6igUFU9rZdmalM7qOxSDMjzWyai2KUJ1ScI3prGdCU1CZDJ/YqzSQ
 ==
Received: from ppma11.dal12v.mail.ibm.com
 (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2ueqg1y-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 19:26:39 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
 by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFYObi3599771; Mon, 21 Dec 2026 19:26:39 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
 by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xydtne-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 21 Dec 2026 19:26:39 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BLJQcKN4981660
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Dec 2026 19:26:38 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E4FD558055;
 Mon, 21 Dec 2026 19:26:37 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 726E55805D;
 Mon, 21 Dec 2026 19:26:37 +0000 (GMT)
Received: from [9.47.158.153] (unknown [9.47.158.153])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon, 21 Dec 2026 19:26:37 +0000 (GMT)
Message-ID: <f8919faf-6c19-495e-898c-5aac3bd2e6dc@linux.ibm.com>
Date: Mon, 21 Dec 2026 14:26:36 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] backends/tpm: add vTPM health check ping and QMP
 interface
To: Chakravarthy Arisetty <arisetty@gmail.com>, qemu-devel@nongnu.org
Cc: stefanb@linux.vnet.ibm.com, armbru@redhat.com, eblake@redhat.com,
 Chakravarthy Arisetty <carisett@akamai.com>
References: <20261217023601.32726-1-carisett@akamai.com>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20261217023601.32726-1-carisett@akamai.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX8Eawn+fMtsgL
 8BY/ocV0CAhqL3allXJ3HacKKAl2BNs6vEjk6VoAwN8aViXuV+iqSHrQzzWX9/NL0iGOaP+xyK5
 6rJYHaqgRF964hCRLjSsXWovlAmvHNxT5s0tqMKObHX/y7Lo/rwk6XGoJDkXPQnuLkcHG40p0B9
 P38xoleNAnghmKc/Pi6ol0kJgUXVJ8OFFNbfN7MOLpghwo2IhiEfZXKGTq/kJY0evF4865gxPUk
 ZOTkoNpU4c+Dulo2KVZLzNgSfvoKh7Y5oTe+/xR2Ge8K8x33y6keFEaz2vg29HpP0ThRoaZsfQP
 d3MFE2o4N+/v54OJikttDu14RlYrTDPtPg3NKCBxw71DVfhZh4PzqYdlhTQQeWhYLeIaUOi/obZ
 e2OHrv8ye7ZEiMnZKQOTvShO+DJEUAhYQ2bX0KrpbpYgrwmY9PyLMPUcpymlJ1+vu0nE3TW0DOb
 l6+q01hPBOh5rBf0s/w==
X-Proofpoint-ORIG-GUID: B5jxugmbSGGv8J4Wf_iMXSZ5MfF9CJRu
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b297d70 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=JpbBNPPw1OoNacWCvHIA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX7HYpbgKlgqmR
 ljuwLGR9TwhNdYyAKd+4w4gJkQ6MahCgn+OfjYqzcvIE1n+rFGXJ2Gs568CC8cEWjr10kmaKqsj
 44qzSpDMwMtI1vneVOEQdB4lJEuNB6M=
X-Proofpoint-GUID: AoIK_TJ-v_Dv0XMr2SlUSJ2wBdXzCva3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1011 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043
Received-SPF: pass client-ip=148.163.158.5; envelope-from=stefanb@linux.ibm.com;
 helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 9:35 PM, Chakravarthy Arisetty wrote:
> Hi all,
> 
> This series adds a lightweight health-check mechanism for QEMU's
> tpm-emulator backend to detect hung or unresponsive swtpm processes.

Do you have a reproducer for a hung or unresponsive swtpm process beyond 
the things that have recently been fixed? swtpm is not supposed to 
become unresponsive (due to crash) and it would be a bug in swtpm if it 
became so unresponsive that it doesn't send responses back.

> 
> Motivation
> ----------
> When an external swtpm daemon stops responding (e.g., due to a stall or
> deadlock), QEMU currently has no proactive way to detect the outage

Which deadlock? I would rather fix deadlocks in swtpm if they are known 
to occur than introducing pings...

> over the control channel and surface it to management layers.
> 
> Summary of changes
> ------------------
> Patch 1 adds CMD_PING (0x14) / PTM_PING definitions to tpm_ioctl.h,
> a generic tpm_backend_ping() hook, a periodic health-check timer in
> tpm-emulator (5s interval, 1s timeout), and stale-response draining
> (tpm_emulator_drain_stale_ping()) so delayed responses from a timed-out
> ping do not desynchronize subsequent control commands (such as
> CMD_SET_LOCALITY or CMD_CANCEL_TPM_CMD) when swtpm resumes.
> 
> Patch 2 adds TPMHealthInfo, the on-demand query-tpm-health QMP command
> (returning health status and round-trip latency per backend), and the
> edge-triggered TPM_HEALTH_CHANGED QMP event on state transitions.
> 
> Companion swtpm change
> ----------------------
> This series depends on adding CMD_PING (0x14) support to swtpm over
> the control channel. I will coordinate the corresponding swtpm patch
> in parallel.
> 
> Testing
> -------
> Verified against a live swtpm-backed guest (with -smp 2 and tpm-crb)
> by pausing and resuming swtpm with SIGSTOP / SIGCONT:
> - Sending SIGSTOP triggers a PTM_PING timeout and emits
>    TPM_HEALTH_CHANGED with "healthy": false.
> - Sending SIGCONT recovers the channel, drains any delayed ping
>    response bytes without control-channel desynchronization, and emits
>    TPM_HEALTH_CHANGED with "healthy": true.
> - Subsequent query-tpm-health calls and guest TPM commands succeed
>    without guest vCPU lockups.
> 
> AI-used-for: code, docs
> 
> Chakravarthy Arisetty (2):
>    backends/tpm: add PTM_PING health check over swtpm control channel
>    qapi/tpm: add query-tpm-health command and TPM_HEALTH_CHANGED event
> 
>   backends/tpm/tpm_backend.c   |  12 +++
>   backends/tpm/tpm_emulator.c  | 193 +++++++++++++++++++++++++++++++++++
>   backends/tpm/tpm_ioctl.h     |   2 +
>   include/system/tpm_backend.h |   4 +
>   qapi/tpm.json                |  55 ++++++++++
>   system/tpm.c                 |  37 +++++++
>   6 files changed, 303 insertions(+)
> 


