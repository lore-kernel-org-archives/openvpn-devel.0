Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371CF606A327
	for <openvpn-devel@archiver.kernel.org>; Sun, 13 Dec 2026 16:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=W6/w0KU/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=cdlQ+tMU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=A/zav9nD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=JUbV8GLc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yEwII8OytKdw68cIPqhFLBHursz7mvInUasMcM/SrD8=; b=W6/w0KU/lT1lBbkoEg53kOm5zL
	01zFWQ6nEVWaMxA/bkM92FEQFkkbYvV2QvvLNB8rdru0fQF8JHsXthEL87rBKfmhiDsAOwFHRJmZ0
	oWdKWLiJkGRCxbEYc4rEIo5bxx4qEfg4PgkKD3ehPH6OYKZvgK9Ls0VZYdICUESdj86I=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xcmdl-000000001rH-2ZCT;
	Sun, 13 Dec 2026 16:41:37 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xcmdk-000000001r8-3hXl
 for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:41:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UWDhsM7sak11VlRaJ9OGcw0Sjpqt/9lLTwrg2OPBYYM=; b=cdlQ+tMUgiT20YmMY/G3iqmafz
 EIbICnjqXFt8glP12tNLrF0XCqv1A9nIssuju/OtcmLbe2/lnhGB0LK+uiNP8aG4wDDcFZO6XQHqp
 pkPea2s/9BP8SKRd8AmPG+0+j3qQIk88Ui0BTiquSOOSQ5XIqOwXTZ0AnKclWZVsI/R0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=UWDhsM7sak11VlRaJ9OGcw0Sjpqt/9lLTwrg2OPBYYM=; b=A/zav9nDJRWdzc274zd4F0srwT
 Kzy13DFRahdansaLXFJNX2O2mVD4fY+FOe6WookWUaaAGwdfPyTG7OvDZO6vt6587BWQcaQVaVHCJ
 xBd7+T4pJdBoIKFpDwmlL8tm1ATTOSbBpt0mqI4DjgJc4rqgD97h0UY1IQ6LrnFJnL74=;
Received: from mail-wm1-f54.google.com ([209.85.128.54])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xcmdk-0000000080q-0YIO for openvpn-devel@lists.sourceforge.net;
 Sun, 13 Dec 2026 16:41:36 +0000
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso22046405e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Sun, 13 Dec 2026 08:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797180089; x=1797784889; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UWDhsM7sak11VlRaJ9OGcw0Sjpqt/9lLTwrg2OPBYYM=;
 b=JUbV8GLcUmZLljQEQ+lsI6lnxneWHmHqWD++3fpLU9k+l/ELODUMTq/ru5aKeNU7jo
 dNmLTt4ioUmtfWB757HW9/1jGQLXxrp3xDQvTwbX+JxOclB7w8BjIpg4SHJ9Fmu3VVbB
 /VLJeyyKaUroHgCTo53rMn07/sM5oc3KahZSjrEbPxt0QVJN2QZqUr/wvgxGLESYzt19
 6zAsMgQ89njrTN+r1rvDPACIZKsbMOgdLvKS1Dbcy1iOLPXoDJrpdGGQa8pGZWsadORB
 pYNkFTA5uxQP4N17ULYXQaPQ9XOlITI17+0j1UTRgYmJfQy9H/odUoU5jg8brSwstOOe
 88Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797180089; x=1797784889;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=UWDhsM7sak11VlRaJ9OGcw0Sjpqt/9lLTwrg2OPBYYM=;
 b=Ruixkv2HZpzZpPTp9V6RM6bB4erurO+UFVf4DzSdGejTg+DBV8l9WIHhX3EFCJy9Eg
 tskQgbTMVm4asP6o1YaNS9UhgSJN2tIZ6WH9mIW16t2QfSHtHIfcyWE89gcrq/yj8DQ+
 FC7FZGyUrNGsYD82kshbsrHXsfO2Ky1P5yj2Pc7V0lrJlNE8UVzB5+erbnkK/a09r4dC
 NBEZL1Od16E6RRez2NgEL+ByPqXBynTXrZjATM4yFxkjo1k7D0SAT7ESQ7S41Vp91qdW
 Nz6N0qQuoh7Jh5oafAlONn36cKAsqaExwI4gN6+Y0EowZBkckGrlhXGWRZAv773CQyOt
 S7Qg==
X-Gm-Message-State: APuU4Z8ZL/QSSSs6vjiczaZaXWLLNbhuFgnftr/Vp8oY/vtPYJrK8Bgg
 lWSmEpwCinOMQS+D9OtwtsPf6UO47N1CfMN/OYhNIoT01Yg3SJK5hxV+wVE5rWKl8c0TSlR8gJy
 24/+NnCH6M5+VA19snaHS3VNlCnWzVmPbHNw2XtXS6+SxA32l1dFdiWyoHxBrBrLo8Kxi
X-Gm-Gg: AZFdTZcWfoyaEZ3j0we0MgKQ6ckecOPXxBjrW6lpN/228jlxhrMDXrRx94KguMOQs4h
 t7z8x/65VUmM9JySTRIL4qZrjdOX96DHutXWjEhN48WUjxyU8i3w+P/PGpyAjH3citlaqmyU8Ay
 NjyCxKes3JFUnyjSb+3QXa09G0I4Jl0WnvUf0NBDUa/qJT+Y+OYpp5dTMWc4g5XX8kV5RTzqEh8
 Mh3o/7MJmUrdGARS0TZn+NOWOWg3bd+cOOsNbmFSIMJfsq9T8Vrq+J9/0kU1d0oQpwlN9g7Tv4t
 QRPFFvTtyJIm5qdoCdKuh+gTxfixzaJKZLje4HtqKY+ZyzrHSWvPw2R/CLdABgVRi082FIM2pmg
 LZNoIPhOxaUZnwPOMKlAwG7wv+PyArSeNZ4R5HSaPUOlD1V5xx9VnyrCiI7dmmZbP+0Q9ANOxMS
 xuFuyXf2OFD3YpjglQ6Xc2ZBvrUXjGe9RrZpgUcPk+kW+HRohDu29jAyL1zvsSBvUcR5SoIBpFe
 D3SI2ikOFwLjon8OZYJiUBjhUFzwHFTVHm/Ib/CXymZLEhXerKYzLg7tOuT3UQkRWG1KpapJFpW
 45l0ftYQm9lDbGsfavFq/Km4Hd2lNDUxfuQ9j7WKSJynL8fHOaIfgfmBhE1lU8AuwXuiCfiR617
 YCaQZEjTv4qHyqbAmf9oLfSFh2j3rLFYRPsthDnTchgjA6aj7OFdNd/kEpKD2Ghwl2eopezQSNb
 /OH6+WB6HVXZfYMLZB7UreE77RPINX+EUKtzGoWPOh5RgC9oa0UlgV3Jjxk2Q=
X-Received: by 2002:a05:600c:348c:b0:4bd:8175:c4ee with SMTP id
 5b1f17b1804b1-4bd8175c644mr16436495e9.8.1797180089433; 
 Sun, 13 Dec 2026 08:41:29 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae4e83sm245690345e9.3.2026.12.13.08.41.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 08:41:29 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sun, 13 Dec 2026 16:41:27 +0000
To: Frank Lichtenheld <frank@lichtenheld.com>,
 =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
X-Gerrit-Change-Number: 2418
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2418?usp=email>
X-Gerrit-Commit: 44c05a23717ce6e9d2dc63c6de4f6cb52335806f
In-Reply-To: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
References: <gerrit.1796940890000.I027a4a354b355f562849b20a893f3121946b9ad2@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2OTQwODkwMDAwLkkwMjdhNGEzNTRiMzU1ZjU2Mjg0OWIyMGE4OTNmMzEyMTk0NmI5YWQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <1f1db5c818ad4f7cd801e35d8ac3b96853aabe89-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcmdk-0000000080q-0YIO
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: mtu: Make BUF_SIZE
 a size_t to avoid conversion warnings
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============4320323551504830113=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4320323551504830113==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="G3Ky8CLTd2Q="; charset=UTF-8

--G3Ky8CLTd2Q=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by Frank Lichtenheld=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
418?usp=3Demail )

The following approvals got outdated and were removed:
C=
ode-Review+2 by R=C4=83zvan Cojocaru


Change subject: mtu: Make BUF_SIZE a=
 size_t to avoid conversion warnings
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

mtu: Make BUF_SIZE a size_t to avoid conversion w=
arnings

It is only used as argument to calls of alloc_buf(_gc)
so it shoul=
d be size_t everywhere=2E In the case of
reliable_init this call was indire=
ct, so change the
buf_size param to be size_t as well=2E

Change-Id: I027a4=
a354b355f562849b20a893f3121946b9ad2
Signed-off-by: Frank Lichtenheld <frank=
@lichtenheld=2Ecom>
Acked-by: Razvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418
Message-Id: <2026121=
1152600=2E20484-1-gert@greenie=2Emuc=2Ede>
URL: https://www=2Email-archive=
=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42638=2Ehtml
Signed-off-b=
y: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/openvpn/mtu=2Eh
M src/o=
penvpn/reliable=2Ec
M src/openvpn/reliable=2Eh
3 files changed, 3 insertion=
s(+), 3 deletions(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvp=
n refs/changes/18/2418/3

diff --git a/src/openvpn/mtu=2Eh b/src/openvpn/mt=
u=2Eh
index 8f07e75=2E=2E5d98ffe 100644
--- a/src/openvpn/mtu=2Eh
+++ b/src=
/openvpn/mtu=2Eh
@@ -185,7 +185,7 @@
  * data=2E Also crypto needs an extra=
 block for encryption=2E Therefore tailroom is
  * larger than the headroom=
=2E
  */
-#define BUF_SIZE(f) ((f)->buf=2Eheadroom + (f)->buf=2Epayload_siz=
e + (f)->buf=2Etailroom)
+#define BUF_SIZE(f) ((size_t)((f)->buf=2Eheadroom=
 + (f)->buf=2Epayload_size + (f)->buf=2Etailroom))
 
 /*
  * Function proto=
types=2E
diff --git a/src/openvpn/reliable=2Ec b/src/openvpn/reliable=2Ec
i=
ndex b045b1f=2E=2E21aed2f 100644
--- a/src/openvpn/reliable=2Ec
+++ b/src/o=
penvpn/reliable=2Ec
@@ -317,7 +317,7 @@
 #endif
 
 void
-reliable_init(stru=
ct reliable *rel, int buf_size, int offset, int array_size, bool hold)
+rel=
iable_init(struct reliable *rel, size_t buf_size, int offset, int array_siz=
e, bool hold)
 {
     CLEAR(*rel);
     ASSERT(array_size > 0 && array_size=
 <=3D RELIABLE_CAPACITY);
diff --git a/src/openvpn/reliable=2Eh b/src/openv=
pn/reliable=2Eh
index 7b6fced=2E=2E7f05d3e 100644
--- a/src/openvpn/reliabl=
e=2Eh
+++ b/src/openvpn/reliable=2Eh
@@ -262,7 +262,7 @@
  *     structure =
can store simultaneously=2E
  * @param hold description
  */
-void reliable=
_init(struct reliable *rel, int buf_size, int offset, int array_size, bool =
hold);
+void reliable_init(struct reliable *rel, size_t buf_size, int offse=
t, int array_size, bool hold);
 
 /**
  * Free allocated memory associated =
with a reliable structure and the pointer

-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: I027a4a354b355f562849b20a893f3121946b9ad2
Gerrit=
-Change-Number: 2418
Gerrit-PatchSet: 3
Gerrit-Owner: Frank Lichtenheld <fr=
ank@lichtenheld=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>
Gerrit-Reviewer: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>
Gerri=
t-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--G3Ky8CLTd2Q=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by Fran=
k Lichtenheld=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2418?usp=3Demail">View Change</a></p><p>The following approvals got outda=
ted and were removed:
Code-Review+2 by R=C4=83zvan Cojocaru</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">mtu: Make BUF_SIZE a size_t to avoid conversion warnings<br><br>It is o=
nly used as argument to calls of alloc_buf(_gc)<br>so it should be size_t e=
verywhere=2E In the case of<br>reliable_init this call was indirect, so cha=
nge the<br>buf_size param to be size_t as well=2E<br><br>Change-Id: I027a4a=
354b355f562849b20a893f3121946b9ad2<br>Signed-off-by: Frank Lichtenheld &lt;=
frank@lichtenheld=2Ecom&gt;<br>Acked-by: Razvan Cojocaru &lt;razvanc@mailbo=
x=2Eorg&gt;<br>Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418<=
br>Message-Id: &lt;20261211152600=2E20484-1-gert@greenie=2Emuc=2Ede&gt;<br>=
URL: https://www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2En=
et/msg42638=2Ehtml<br>Signed-off-by: Gert Doering &lt;gert@greenie=2Emuc=2E=
de&gt;<br>---<br>M src/openvpn/mtu=2Eh<br>M src/openvpn/reliable=2Ec<br>M s=
rc/openvpn/reliable=2Eh<br>3 files changed, 3 insertions(+), 3 deletions(-)=
<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospace,monospa=
ce; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet:29418/ope=
nvpn refs/changes/18/2418/3</pre><pre style=3D"font-family: monospace,monos=
pace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/mtu=2Eh b/src/=
openvpn/mtu=2Eh</span><br><span>index 8f07e75=2E=2E5d98ffe 100644</span><br=
><span>--- a/src/openvpn/mtu=2Eh</span><br><span>+++ b/src/openvpn/mtu=2Eh<=
/span><br><span>@@ -185,7 +185,7 @@</span><br><span>  * data=2E Also crypto=
 needs an extra block for encryption=2E Therefore tailroom is</span><br><sp=
an>  * larger than the headroom=2E</span><br><span>  */</span><br><span sty=
le=3D"color: hsl(0, 100%, 40%);">-#define BUF_SIZE(f) ((f)-&gt;buf=2Eheadro=
om + (f)-&gt;buf=2Epayload_size + (f)-&gt;buf=2Etailroom)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+#define BUF_SIZE(f) ((size_t)((f)-&gt=
;buf=2Eheadroom + (f)-&gt;buf=2Epayload_size + (f)-&gt;buf=2Etailroom))</sp=
an><br><span> </span><br><span> /*</span><br><span>  * Function prototypes=
=2E</span><br><span>diff --git a/src/openvpn/reliable=2Ec b/src/openvpn/rel=
iable=2Ec</span><br><span>index b045b1f=2E=2E21aed2f 100644</span><br><span=
>--- a/src/openvpn/reliable=2Ec</span><br><span>+++ b/src/openvpn/reliable=
=2Ec</span><br><span>@@ -317,7 +317,7 @@</span><br><span> #endif</span><br>=
<span> </span><br><span> void</span><br><span style=3D"color: hsl(0, 100%, =
40%);">-reliable_init(struct reliable *rel, int buf_size, int offset, int a=
rray_size, bool hold)</span><br><span style=3D"color: hsl(120, 100%, 40%);"=
>+reliable_init(struct reliable *rel, size_t buf_size, int offset, int arra=
y_size, bool hold)</span><br><span> {</span><br><span>     CLEAR(*rel);</sp=
an><br><span>     ASSERT(array_size &gt; 0 &amp;&amp; array_size &lt;=3D RE=
LIABLE_CAPACITY);</span><br><span>diff --git a/src/openvpn/reliable=2Eh b/s=
rc/openvpn/reliable=2Eh</span><br><span>index 7b6fced=2E=2E7f05d3e 100644</=
span><br><span>--- a/src/openvpn/reliable=2Eh</span><br><span>+++ b/src/ope=
nvpn/reliable=2Eh</span><br><span>@@ -262,7 +262,7 @@</span><br><span>  *  =
   structure can store simultaneously=2E</span><br><span>  * @param hold de=
scription</span><br><span>  */</span><br><span style=3D"color: hsl(0, 100%,=
 40%);">-void reliable_init(struct reliable *rel, int buf_size, int offset,=
 int array_size, bool hold);</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+void reliable_init(struct reliable *rel, size_t buf_size, int offs=
et, int array_size, bool hold);</span><br><span> </span><br><span> /**</spa=
n><br><span>  * Free allocated memory associated with a reliable structure =
and the pointer</span><br></pre><p>To view, visit <a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail">change 2418</a>=2E To unsubs=
cribe, or for help writing mail filters, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemt=
ype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action"=
 itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D=
"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2418?usp=3Demail"/><meta itempr=
op=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:no=
ne"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Ge=
rrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: ma=
ster </div>
<div style=3D"display:none"> Gerrit-Change-Id: I027a4a354b355f5=
62849b20a893f3121946b9ad2 </div>
<div style=3D"display:none"> Gerrit-Change=
-Number: 2418 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 3 </div>=

<div style=3D"display:none"> Gerrit-Owner: Frank Lichtenheld &lt;frank@lic=
htenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arn=
e Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; <=
/div>
<div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-dev=
el@lists=2Esourceforge=2Enet&gt; </div>

</body></html>
--G3Ky8CLTd2Q=--


--===============4320323551504830113==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4320323551504830113==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4320323551504830113==--

