Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B536606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=aDWapja9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYl0s-0002jO-5H; Wed, 02 Dec 2026 09:08:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xYl0Q-0002iE-K6; Wed, 02 Dec 2026 09:08:25 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nnmlinux@linux.ibm.com>)
 id 1xYl0K-0002TD-Ei; Wed, 02 Dec 2026 09:08:20 -0500
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2AM55b3160503; Wed, 2 Dec 2026 14:08:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=p//zTd
 NQbKIF3aWsXaf3QYyBmkWansEjlzEk99jngsY=; b=aDWapja9XwW9wwBfuS8Vob
 AijG9HMMaBRDXHltFOoZXW3dQTLx5PChbamJYb6GzxdzyYpb5qObB8B8CWSoRCbt
 mPpYixAUyB6FtKb0QIwn/kICxLUlahGdBIWOYk46H3GZxgKd7MrIsWOcpBFFwGte
 XXmVaPjsyi7XU9bVa4UycWdpPvbn9uVTpBjA06IhEQUSS4MeR3LmE0H1KlJTURe+
 kexX2vpHPb2ROO0MjgytzhAvuQfE7t8JBu6YizIsokzWam6Aeu6RsB8HFrRtfs1f
 RXXNpjkzt1I9do1GDc7+eW8P1H5bHoCC93MqnJTKYl6yK5RqolCbO3pcIPOhyJyg
 ==
Received: from ppma13.dal12v.mail.ibm.com
 (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchsyx3-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 14:08:02 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
 by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2BYl8m1626995; Wed, 2 Dec 2026 14:08:01 GMT
Received: from smtprelay05.fra02v.mail.ibm.com ([9.218.2.225])
 by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq49q9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 02 Dec 2026 14:08:01 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com
 [10.20.54.101])
 by smtprelay05.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6B2E7vPA49938712
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 2 Dec 2026 14:07:57 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 9D2C82004B;
 Wed,  2 Dec 2026 14:07:57 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5C36020040;
 Wed,  2 Dec 2026 14:07:52 +0000 (GMT)
Received: from [9.124.212.61] (unknown [9.124.212.61])
 by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  2 Dec 2026 14:07:52 +0000 (GMT)
Message-ID: <3ae68bf0-9636-49fc-8d95-bdd66a48adc0@linux.ibm.com>
Date: Wed, 2 Dec 2026 19:37:51 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 0/8] ppc/spapr: VOF disk image (qcow2) boot support
To: uverma@linux.ibm.com, qemu-devel@nongnu.org, qemu-ppc@nongnu.org,
 aik@amd.com, avnish@linux.ibm.com
Cc: pbonzini@redhat.com, th.huth@posteo.eu, sbhat@linux.ibm.com,
 harshpb@linux.ibm.com, amachhiw@linux.ibm.com, rathc@linux.ibm.com,
 balaton@eik.bme.hu, philmd@linaro.org, npiggin@gmail.com,
 marcandre.lureau@redhat.com, fam@euphon.net, alex.bennee@linaro.org,
 richard.henderson@linaro.org
References: <20261002052605.605858-1-uverma@linux.ibm.com>
Content-Language: en-US
From: Narayana Murty N <nnmlinux@linux.ibm.com>
In-Reply-To: <20261002052605.605858-1-uverma@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXyp4NQfJ6H3NM
 Ab+YIVd7FHymkvWnFONDUtzygoVFe3SywLEqcSdp+J0oDl9p+6DCN45FHa0/LkC7DnuY9R+gY+e
 3Tm/k6+KaNWxYsgAP29znk64kZvzrrQB9HsIYcvJg2KI77/D20u60wfBEIuVOUB/29X1NYHXn+N
 izm9dU/IQ1d/zIDB3q82QmkcX2utVL6vDiqqaVLv7iHxfEJjx2iJ+QetdtdwPbe2/3GPS4+Ch0Q
 6lZOo3cZ25JmtdyBryCgFluM6pmsH5NwuvxGCHzOfbc9R/pRKucN2hNbIbUQU69liGaELG6Ed87
 rD+63vrmESTthb3DRhXMZ/bQzlhvdViksiPdA5WrPCpofCOK438z3AlIeUABnx/PXMv6WCsT2ZZ
 aWkg7GnlcM7LyklRcoBENQcWJTf2nX71eeqOQu060jelzcgvT1ihVNGnBeJPv7PCixi0tmxjTJF
 CvTU4OKj5IhEgYnEGow==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b102642 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=EGYj-OwPAAAA:8 a=20KFwNOVAAAA:8 a=VnNF1IyMAAAA:8 a=Mz8ajqjhHXpuSNkjg48A:9
 a=QEXdDO2ut3YA:10 a=xQyHFheebwQZ3wMG2Lhb:22
X-Proofpoint-ORIG-GUID: _FcSmHjSdKbzcuMwVi40XuiXWflYssvZ
X-Proofpoint-GUID: lxZ3dHrCWmao6knZlOktWXi5GbKJ6xKp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfXxhYW7DGYZxWs
 7N79SuImG5+V7Tmltm+n6KlTLF1GBJ9Rsh4s4M6MKQ7m9uYYVSij85pdOQsow0aGl1W7VbkpFWn
 DnLqheNAp4tu0lkxEiKjRIplceoL07Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056
Received-SPF: pass client-ip=148.163.158.5;
 envelope-from=nnmlinux@linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Utkarsh,

Thanks for the updated RFC series.

The series looks much better structured compared to v1, and most of the 
concerns raised during the previous review appear to have been addressed.

The overall approach and the incremental introduction of the 
functionality look good to me.

I agree with Zoltan's suggestions on keeping the machine-specific 
implementation separate from the generic VOF code. This should also make 
the framework easier to extend for other backends in the future.

I have added a few additional comments on the individual patches, mainly 
around validation, backend lifetime and memory management.

Looking forward to the next revision.

Thanks,
Narayana Murty.

On 02/10/26 10:55 AM, uverma@linux.ibm.com wrote:
> From: Utkarsh Verma <uverma@linux.ibm.com>
> 
> This series adds support for booting from a disk image under the Virtual Open
> Firmware (VOF) path for sPAPR/pseries machines in QEMU.
> 
> The most common use case for pseries VMs is booting from a distro qcow2 disk
> image. These images carry a PReP boot partition containing GRUB2, which in turn
> loads the kernel and initrd via IEEE 1275 client interface calls.
> VOF currently only supports direct -kernel/-initrd boot; there is no
> firmware-mediated path to hand off to a bootloader on disk. This series
> implements that missing path, making VOF capable of handling the standard
> distro qcow2 boot flow without requiring SLOF.
> 
> This series takes reference from an earlier implementation by Alexey
> Kardashevskiy [1] which explored the same concept but was not carried forward at
> the time.
> 
> The existing load_elf function works on a file, whereas in the VOF the PReP
> partition (GRUB) is read from the disk image and loaded in the memory, also
> on loading the PReP partition in the guest memory the /memory@0/available FDT
> needs to be properly updated for each PT_LOAD segment of the core.elf file
> of the GRUB (PReP partition).
> 
> Implemented a new public elf loader API load_elf_ram_sym_buf() to resolve both
> these issues.
> - load_elf_ram_sym_buf() accepts a caller-supplied memory buffer instead of a
>    filename, using g_file_open_tmp() to obtain an anonymous file descriptor for
>    the caller-supplied buffer. This means the ELF image has 2 copies, the
>    caller's heap buffer and the temporary file. For typical PReP partition sizes
>    (~4 MB) this is acceptable, but if a more memory-efficient approach is
>    preferred we are open to alternatives. Feedback on the preferred direction is
>    welcome.
> - Also, added optional segment_fn_t callback in load_elf_ram_sym_buf() through
>    the internal elf_ops.h.inc template; it is invoked once per PT_LOAD segment
>    after the load address is resolved, allowing callers to perform per-segment
>    work such as VOF memory claims.
> 
> When no -kernel is given, spapr_vof_reset() calls a newly implemented function
> spapr_vof_try_prep_boot() which iterates attached block backends, scans
> partitions for a PReP boot partition, reads the partition contents into a
> host buffer, calls load_elf_ram_sym_buf() to load the GRUB in the guest memory,
> and on success stores the ELF entry point in spapr->kernel_addr.
> spapr_vof_client_dt_finalize() then writes the entry point into
> /chosen/qemu,boot-kernel so VOF then transfers control to GRUB.
> 
> - Partition scanner (spapr_vof_partition.c): scans MBR and GPT partition tables
>    on a BlockBackend to locate the PReP boot partition.
> 
> - Core loader extension (hw/core/loader.c): new load_elf_ram_sym_buf() API loads
>    a 32/64-bit ELF binary from a caller-supplied memory buffer, reusing the
>    existing load_elf32/load_elf64 paths. A new segment_fn_t callback in
>    elf_ops.h.inc lets callers act on each PT_LOAD segment as it is resolved.
> 
> - read, seek OF services: two previously unimplemented IEEE 1275 client
>    services, covering block device I/O needed by GRUB.
> 
> - vscsi-report-luns method: walks the SCSIBus and builds the LUN report table
>    in guest memory in the format expected by GRUB's ofdisk driver, matching
>    SLOF's dev-generate-srplun encoding.
> 
> - VTY write/read routing: routes console I/O through the VTY chardev backend;
>    promotes vty_getchars to external linkage. Also opens a stdin ihandle in
>    addition to stdout so GRUB can read from the console.
> 
> - FDT "disk" wildcard child node (spapr_vscsi.c): emits a single generic "disk"
>    child FDT node under the vSCSI adapter (without a per-LUN suffix), matching
>    the actual Open Firmware behaviour. The path_offset() wildcard fallback
>    resolves any "disk@<srp-lun>" open request to this shared node; the LUN is
>    extracted from the path string at runtime in vof_do_open().
> 
> We used AI to build prototype with manual changes incorporated as identified
> during debugging multiple issues faced while making it work, hence using below
> tag as being discussed in the ongoing AI policy patch:
> [PATCH v4 0/4] docs/devel, AGENTS.md: a completely new policy on AI-generated contributions
> Link to the patch [2].
> AI-used-for: Code
> 
> Testing:
> 
> The series has been tested end-to-end by booting a RHEL9.7 qcow2 image on a
> pseries machine with VOF enabled (no SLOF).
> 
> build$ ./qemu-system-ppc64 -M pseries,x-vof=on -cpu power9 -m 2G \
> -hda ../../rhel-guest-image-9.7-20251021.0.ppc64le.qcow2 -nographic
> qemu-system-ppc64: warning: TCG doesn't support requested feature, cap-cfpc=workaround
> qemu-system-ppc64: warning: TCG doesn't support requested feature, cap-ibs=workaround
> qemu-system-ppc64: warning: TCG doesn't support requested feature, cap-ccf-assist=on
> Welcome to GRUB!
> <snip>
>                                 GRUB version 2.06
> 
>   +----------------------------------------------------------------------------+
>   |*Red Hat Enterprise Linux (5.14.0-611.5.1.el9_7.ppc64le) 9.7 (Plow)         |
>   |                                                                            |
>   |                                                                            |
>   |                                                                            |
>   |                                                                            |
>   |                                                                            |
>   |                                                                            |
>   |                                                                            |
>   |                                                                            |
>   |                                                                            |
>   |                                                                            |
>   |                                                                            |
>   +----------------------------------------------------------------------------+
> 
>        Use the ^ and v keys to select which entry is highlighted.
>        Press enter to boot the selected OS, `e' to edit the commands
>        before booting or `c' for a command-line.
> 
> <snip>
> 
> Red Hat Enterprise Linux 9.7 (Plow)
> Kernel 5.14.0-611.5.1.el9_7.ppc64le on an ppc64le
> 
> Activate the web console with: systemctl enable --now cockpit.socket
> 
> localhost login: root
> Password:
> Last login: Fri Jul 10 01:45:44 on hvc0
> [root@localhost ~]#
> [root@localhost ~]# ls /
> afs  boot  etc	 lib	media  opt   root  sbin  sys  usr
> bin  dev   home  lib64	mnt    proc  run   srv	 tmp  var
> [root@localhost ~]#
> [root@localhost ~]# echo "Hello, World!" > hello.txt
> [root@localhost ~]# cat hello.txt
> Hello, World!
> [root@localhost ~]#
> 
> [1] https://lore.kernel.org/qemu-devel/20200203032943.121178-1-aik@ozlabs.ru/#t
> [2] https://lore.kernel.org/qemu-devel/20260930085433.830743-1-pbonzini@redhat.com/
> 
> Utkarsh Verma (8):
>    ppc/spapr: add PReP boot partition detection
>    hw/loader: add load_elf_ram_sym_buf() for in-memory ELF loading
>    ppc/spapr: add baseline VOF disk boot support
>    ppc/spapr: add VTY backend support to OF read/write/open services
>    ppc/spapr: add block device backend to VOF open/read/write/seek
>      services
>    spapr_vscsi: add VOF disk nodes to the device tree
>    ppc/spapr: strip OF path argument suffix in path_offset
>    ppc/spapr: implement vscsi-report-luns call-method for PAPR vSCSI
> 
>   hw/char/spapr_vty.c          |   2 +-
>   hw/core/loader.c             |  81 +++++-
>   hw/ppc/meson.build           |   5 +-
>   hw/ppc/spapr_vof.c           | 164 +++++++++++-
>   hw/ppc/spapr_vof_partition.c | 272 ++++++++++++++++++++
>   hw/ppc/trace-events          |   4 +
>   hw/ppc/vof.c                 | 475 ++++++++++++++++++++++++++++++++++-
>   hw/scsi/spapr_vscsi.c        |  23 ++
>   include/hw/core/loader.h     |  30 +++
>   include/hw/elf_ops.h.inc     |  12 +-
>   include/hw/ppc/spapr_vio.h   |   1 +
>   include/hw/ppc/spapr_vof.h   |  14 ++
>   include/hw/ppc/vof.h         |   2 +
>   13 files changed, 1070 insertions(+), 15 deletions(-)
>   create mode 100644 hw/ppc/spapr_vof_partition.c
>   create mode 100644 include/hw/ppc/spapr_vof.h
> 


